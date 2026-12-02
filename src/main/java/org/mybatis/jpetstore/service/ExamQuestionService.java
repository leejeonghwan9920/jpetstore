/*
 *    Copyright 2010-2026 the original author or authors.
 *
 *    Licensed under the Apache License, Version 2.0 (the "License");
 *    you may not use this file except in compliance with the License.
 *    You may obtain a copy of the License at
 *
 *       https://www.apache.org/licenses/LICENSE-2.0
 *
 *    Unless required by applicable law or agreed to in writing, software
 *    distributed under the License is distributed on an "AS IS" BASIS,
 *    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 *    See the License for the specific language governing permissions and
 *    limitations under the License.
 */
package org.mybatis.jpetstore.service;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.EnumMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

import org.mybatis.jpetstore.domain.ExamPolicy;
import org.mybatis.jpetstore.domain.ExamQuestion;
import org.mybatis.jpetstore.domain.Knowledge;
import org.mybatis.jpetstore.domain.KnowledgeArea;
import org.mybatis.jpetstore.domain.Question;
import org.mybatis.jpetstore.domain.QuestionStatus;
import org.mybatis.jpetstore.domain.QuestionType;
import org.mybatis.jpetstore.domain.RiskLevel;
import org.mybatis.jpetstore.mapper.QuestionMapper;
import org.springframework.stereotype.Service;

/** Selects published questions and allocates exactly 100 points across policy areas. */
@Service
public class ExamQuestionService {

  private final QuestionMapper questionMapper;

  public ExamQuestionService(QuestionMapper questionMapper) {
    this.questionMapper = questionMapper;
  }

  /**
   * Composes an exam without member history (preparation checks).
   *
   * @param policy
   *          the effective policy
   * @param knowledge
   *          verified knowledge of the product
   *
   * @return question snapshots (not saved)
   */
  public List<ExamQuestion> compose(ExamPolicy policy, List<Knowledge> knowledge) {
    return compose(policy, knowledge, Map.of());
  }

  /**
   * Composes an exam. Questions the member has not seen come first, then the ones given longest ago (FR-05).
   *
   * @param policy
   *          the effective policy
   * @param knowledge
   *          verified knowledge of the product
   * @param lastUsed
   *          bank question id to the latest time it was given to the member
   *
   * @return question snapshots (not saved)
   */
  public List<ExamQuestion> compose(ExamPolicy policy, List<Knowledge> knowledge, Map<Long, Date> lastUsed) {
    Map<Long, Knowledge> sources = knowledge.stream().collect(Collectors.toMap(Knowledge::getKnowledgeId, k -> k));
    List<Question> bank = questionMapper.getPublishedQuestionListByProduct(policy.getProductId());
    Map<KnowledgeArea, Integer> weights = weights(policy);
    List<ExamQuestion> result = new ArrayList<>();
    List<String> preparationIssues = new ArrayList<>();
    for (KnowledgeArea area : KnowledgeArea.values()) {
      List<Question> available = bank.stream().filter(q -> q.getArea() == area && valid(q, policy, sources))
          .collect(Collectors.toCollection(ArrayList::new));
      Collections.shuffle(available);
      // FR-05: questions the member has not seen come first, then the ones given longest ago
      available.sort(Comparator.comparingLong(
          q -> lastUsed.containsKey(q.getQuestionId()) ? lastUsed.get(q.getQuestionId()).getTime() : Long.MIN_VALUE));
      boolean essayRequired = policy.getRiskLevel() == RiskLevel.HIGH_RISK && area == KnowledgeArea.RESPONSIBILITY;
      if (essayRequired) {
        available.sort((a, b) -> Boolean.compare(b.getType() == QuestionType.ESSAY, a.getType() == QuestionType.ESSAY));
      }
      int requiredCount = area == KnowledgeArea.RESPONSIBILITY ? switch (policy.getRiskLevel()) {
        case NORMAL -> 2;
        case CAUTION -> 3;
        case HIGH_RISK -> 4;
      } : 1;
      boolean missingQuestions = available.size() < requiredCount;
      boolean missingEssay = essayRequired && available.stream().noneMatch(q -> q.getType() == QuestionType.ESSAY);
      if (missingQuestions) {
        preparationIssues.add(area.getLabel() + ": 발행 문제 " + (requiredCount - available.size()) + "개 부족 (현재 "
            + available.size() + "개 / 최소 " + requiredCount + "개)");
      }
      if (missingEssay) {
        preparationIssues.add(area.getLabel() + ": 서술형 발행 문제 최소 1개 필요 (고위험 필수)");
      }
      if (missingQuestions || missingEssay) {
        continue;
      }
      int count = area == KnowledgeArea.RESPONSIBILITY ? requiredCount : Math.min(2, available.size());
      if (weights.get(area) < count) {
        preparationIssues.add(area.getLabel() + " 분야의 배점은 문항 수 이상이어야 합니다.");
        continue;
      }
      List<Question> selected = available.subList(0, count);
      long originalTotal = selected.stream().mapToLong(Question::getPoints).sum();
      int allocated = 0;
      for (int i = 0; i < selected.size(); i++) {
        Question original = selected.get(i);
        int points = i == selected.size() - 1 ? weights.get(area) - allocated
            : Math.max(1, Math.min(weights.get(area) - allocated - (selected.size() - i - 1),
                (int) (weights.get(area) * (long) original.getPoints() / originalTotal)));
        ExamQuestion snapshot = snapshot(original);
        snapshot.setSeq(result.size() + 1);
        snapshot.setPoints(points);
        result.add(snapshot);
        allocated += points;
      }
    }
    if (!preparationIssues.isEmpty()) {
      throw new IllegalStateException(String.join("\n", preparationIssues));
    }
    return result;
  }

  private Map<KnowledgeArea, Integer> weights(ExamPolicy policy) {
    Map<KnowledgeArea, Integer> result = new EnumMap<>(KnowledgeArea.class);
    for (KnowledgeArea area : KnowledgeArea.values()) {
      result.put(area, policy.getRiskLevel() == RiskLevel.NORMAL ? 25 : 20);
    }
    if (policy.getRiskLevel() == RiskLevel.CAUTION) {
      result.put(KnowledgeArea.ENVIRONMENT, 24);
      result.put(KnowledgeArea.DAILY_CARE, 23);
      result.put(KnowledgeArea.LONG_ABSENCE, 23);
      result.put(KnowledgeArea.RESPONSIBILITY, 30);
    } else if (policy.getRiskLevel() == RiskLevel.HIGH_RISK) {
      result.put(KnowledgeArea.RESPONSIBILITY, 40);
    }
    if (policy.getAreaWeights() != null && !policy.getAreaWeights().isBlank()) {
      result.clear();
      try {
        for (String entry : policy.getAreaWeights().split("\\|")) {
          String[] pair = entry.split(":");
          if (pair.length != 2 || result.put(KnowledgeArea.valueOf(pair[0]), Integer.parseInt(pair[1])) != null) {
            throw new IllegalArgumentException();
          }
        }
      } catch (IllegalArgumentException exception) {
        throw new IllegalStateException("분야별 배점 정책을 확인해 주세요.", exception);
      }
    }
    if (result.size() != KnowledgeArea.values().length || result.values().stream().anyMatch(p -> p < 1 || p > 100)
        || result.values().stream().mapToInt(Integer::intValue).sum() != 100
        || policy.getRiskLevel() == RiskLevel.HIGH_RISK && result.get(KnowledgeArea.RESPONSIBILITY) < 40) {
      throw new IllegalStateException("모든 분야에 배점이 있어야 하며 총점은 100점이어야 합니다.");
    }
    return result;
  }

  private boolean valid(Question q, ExamPolicy policy, Map<Long, Knowledge> sources) {
    Knowledge source = sources.get(q.getKnowledgeId());
    if (source == null || !source.isVerified() || !policy.getProductId().equals(source.getProductId())
        || !policy.getProductId().equals(q.getProductId()) || source.getArea() != q.getArea()
        || q.getStatus() != QuestionStatus.PUBLISHED || q.getType() == null || q.getDifficulty() == null
        || q.getQuestion() == null || q.getQuestion().isBlank() || q.getPoints() <= 0 || q.getAnswer() == null
        || q.getAnswer().isEmpty() || q.getAnswer().stream().anyMatch(a -> a == null || a.isBlank())) {
      return false;
    }
    if (q.getType() == QuestionType.MULTIPLE_CHOICE) {
      return q.getOptions() != null && q.getOptions().size() == 4
          && q.getOptions().stream().allMatch(o -> o != null && !o.isBlank())
          && new HashSet<>(q.getOptions()).size() == 4 && q.getAnswer().size() == 1
          && Set.of("1", "2", "3", "4").contains(q.getAnswer().get(0));
    }
    if (q.getType() == QuestionType.OX) {
      return q.getAnswer().size() == 1 && Set.of("O", "X").contains(q.getAnswer().get(0));
    }
    if (q.getType() == QuestionType.ESSAY) {
      return q.getKeyConcepts() != null && !q.getKeyConcepts().isEmpty()
          && q.getKeyConcepts().stream().allMatch(c -> c != null && !c.isBlank()) && source.getKeyConcepts() != null
          && source.getKeyConcepts().containsAll(q.getKeyConcepts());
    }
    return true;
  }

  private ExamQuestion snapshot(Question original) {
    ExamQuestion copy = new ExamQuestion();
    copy.setQuestionId(original.getQuestionId());
    copy.setKnowledgeId(original.getKnowledgeId());
    copy.setArea(original.getArea());
    copy.setType(original.getType());
    copy.setDifficulty(original.getDifficulty());
    copy.setQuestion(original.getQuestion());
    copy.setOptions(original.getOptions() == null ? List.of() : new ArrayList<>(original.getOptions()));
    copy.setAnswer(new ArrayList<>(original.getAnswer()));
    copy.setKeyConcepts(original.getKeyConcepts() == null ? List.of() : new ArrayList<>(original.getKeyConcepts()));
    copy.setExplanation(original.getExplanation());
    return copy;
  }
}
