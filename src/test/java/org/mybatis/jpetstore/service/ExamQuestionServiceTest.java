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

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.Mockito.when;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Map;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.mybatis.jpetstore.domain.Difficulty;
import org.mybatis.jpetstore.domain.ExamPolicy;
import org.mybatis.jpetstore.domain.ExamQuestion;
import org.mybatis.jpetstore.domain.Knowledge;
import org.mybatis.jpetstore.domain.KnowledgeArea;
import org.mybatis.jpetstore.domain.Question;
import org.mybatis.jpetstore.domain.QuestionStatus;
import org.mybatis.jpetstore.domain.QuestionType;
import org.mybatis.jpetstore.domain.RiskLevel;
import org.mybatis.jpetstore.mapper.QuestionMapper;

@ExtendWith(MockitoExtension.class)
class ExamQuestionServiceTest {

  @Mock
  private QuestionMapper questionMapper;

  @InjectMocks
  private ExamQuestionService service;

  @Test
  void prefersUnseenQuestionsThenTheOldestOnes() {
    List<Question> bank = new ArrayList<>();
    bank.add(question(11, KnowledgeArea.ENVIRONMENT));
    bank.add(question(12, KnowledgeArea.ENVIRONMENT));
    bank.add(question(13, KnowledgeArea.ENVIRONMENT));
    bank.add(question(21, KnowledgeArea.DAILY_CARE));
    bank.add(question(31, KnowledgeArea.LONG_ABSENCE));
    bank.add(question(41, KnowledgeArea.RESPONSIBILITY));
    bank.add(question(42, KnowledgeArea.RESPONSIBILITY));
    when(questionMapper.getPublishedQuestionListByProduct("P-1")).thenReturn(bank);
    Map<Long, Date> lastUsed = Map.of(11L, new Date(1_000), 12L, new Date(2_000));

    List<ExamQuestion> exam = service.compose(policy(), knowledge(), lastUsed);

    assertThat(exam).filteredOn(q -> q.getArea() == KnowledgeArea.ENVIRONMENT).extracting(ExamQuestion::getQuestionId)
        .containsExactly(13L, 11L);
    assertThat(exam.stream().mapToInt(ExamQuestion::getPoints).sum()).isEqualTo(100);
  }

  @Test
  void reportsAllMissingAreasWithCounts() {
    when(questionMapper.getPublishedQuestionListByProduct("P-1")).thenReturn(List.of());

    assertThatThrownBy(() -> service.compose(policy(), knowledge())).isInstanceOf(IllegalStateException.class)
        .hasMessageContaining("생활환경: 발행 문제 1개 부족").hasMessageContaining("일상 관리: 발행 문제 1개 부족")
        .hasMessageContaining("장기 부재 대응: 발행 문제 1개 부족").hasMessageContaining("책임구매: 발행 문제 2개 부족");
  }

  @Test
  void reportsMissingEssayEvenWhenResponsibilityCountIsEnough() {
    ExamPolicy policy = policy();
    policy.setRiskLevel(RiskLevel.HIGH_RISK);
    when(questionMapper.getPublishedQuestionListByProduct("P-1"))
        .thenReturn(List.of(question(41, KnowledgeArea.RESPONSIBILITY), question(42, KnowledgeArea.RESPONSIBILITY),
            question(43, KnowledgeArea.RESPONSIBILITY), question(44, KnowledgeArea.RESPONSIBILITY)));

    assertThatThrownBy(() -> service.compose(policy, knowledge())).isInstanceOf(IllegalStateException.class)
        .hasMessageContaining("생활환경: 발행 문제 1개 부족").hasMessageContaining("일상 관리: 발행 문제 1개 부족")
        .hasMessageContaining("장기 부재 대응: 발행 문제 1개 부족").hasMessageContaining("책임구매: 서술형 발행 문제 최소 1개 필요")
        .hasMessageNotContaining("책임구매: 발행 문제");
  }

  private static ExamPolicy policy() {
    ExamPolicy policy = new ExamPolicy();
    policy.setProductId("P-1");
    policy.setRiskLevel(RiskLevel.NORMAL);
    policy.setPassScore(80);
    return policy;
  }

  private static List<Knowledge> knowledge() {
    List<Knowledge> list = new ArrayList<>();
    long id = 1;
    for (KnowledgeArea area : KnowledgeArea.values()) {
      Knowledge knowledge = new Knowledge();
      knowledge.setKnowledgeId(id++);
      knowledge.setProductId("P-1");
      knowledge.setArea(area);
      knowledge.setVerified(true);
      list.add(knowledge);
    }
    return list;
  }

  private static Question question(long id, KnowledgeArea area) {
    Question question = new Question();
    question.setQuestionId(id);
    question.setProductId("P-1");
    question.setKnowledgeId((long) area.ordinal() + 1);
    question.setArea(area);
    question.setType(QuestionType.OX);
    question.setDifficulty(Difficulty.EASY);
    question.setPoints(10);
    question.setQuestion("question " + id);
    question.setAnswer(List.of("O"));
    question.setStatus(QuestionStatus.PUBLISHED);
    return question;
  }

}
