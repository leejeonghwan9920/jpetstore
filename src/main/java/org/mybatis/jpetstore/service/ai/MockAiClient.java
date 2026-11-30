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
package org.mybatis.jpetstore.service.ai;

import java.util.ArrayList;
import java.util.List;

import org.mybatis.jpetstore.domain.Knowledge;
import org.mybatis.jpetstore.domain.Question;
import org.mybatis.jpetstore.domain.QuestionType;
import org.springframework.stereotype.Component;

/**
 * AI client for development and tests. Returns fixed results without calling the API.
 * <p>
 * Questions are made from the knowledge text. Essays are graded by checking whether each key concept appears in the
 * answer (spaces ignored).
 */
@Component
public class MockAiClient implements AiClient {

  @Override
  public List<Question> generateQuestions(QuestionGenerationRequest request) {
    Knowledge knowledge = request.getKnowledge();
    List<String> concepts = knowledge.getKeyConcepts() == null ? List.of() : knowledge.getKeyConcepts();
    List<Question> questions = new ArrayList<>();
    for (int i = 1; i <= request.getCount(); i++) {
      Question question = new Question();
      question.setProductId(knowledge.getProductId());
      question.setKnowledgeId(knowledge.getKnowledgeId());
      question.setArea(knowledge.getArea());
      question.setType(request.getType());
      question.setDifficulty(request.getDifficulty());
      question.setPoints(request.getPoints());
      question.setExplanation(knowledge.getContent());
      String prefix = "[Mock " + i + "] ";
      QuestionType type = request.getType();
      if (type == QuestionType.MULTIPLE_CHOICE) {
        question.setQuestion(prefix + "'" + knowledge.getTitle() + "'에 대한 설명으로 옳은 것은?");
        question.setOptions(List.of(firstSentence(knowledge.getContent()), "특별히 관리하지 않아도 된다.", "어떤 환경에서도 기를 수 있다.",
            "입양 전에 알아볼 내용이 없다."));
        question.setAnswer(List.of("1"));
      } else if (type == QuestionType.OX) {
        question.setQuestion(prefix + firstSentence(knowledge.getContent()));
        question.setAnswer(List.of("O"));
      } else if (type == QuestionType.SHORT_ANSWER) {
        question.setQuestion(prefix + "'" + knowledge.getTitle() + "'의 핵심 개념 하나를 쓰시오.");
        question.setAnswer(concepts.isEmpty() ? List.of("mock") : new ArrayList<>(concepts));
      } else {
        question.setQuestion(prefix + "'" + knowledge.getTitle() + "'에 대해 설명하시오.");
        question.setAnswer(List.of(knowledge.getContent()));
        question.setKeyConcepts(new ArrayList<>(concepts));
      }
      questions.add(question);
    }
    return questions;
  }

  @Override
  public EssayGradingResult gradeEssay(EssayGradingRequest request) {
    String answer = request.getUserAnswer() == null ? "" : request.getUserAnswer().replaceAll("\\s", "");
    List<String> concepts = request.getKeyConcepts() == null ? List.of() : request.getKeyConcepts();
    List<String> included = new ArrayList<>();
    List<String> missing = new ArrayList<>();
    for (String concept : concepts) {
      if (!answer.isEmpty() && answer.contains(concept.replaceAll("\\s", ""))) {
        included.add(concept);
      } else {
        missing.add(concept);
      }
    }
    EssayGradingResult result = new EssayGradingResult();
    result.setIncludedConcepts(included);
    result.setMissingConcepts(missing);
    result.setOffTopic(answer.isEmpty() || !concepts.isEmpty() && included.isEmpty());
    result.setScore(
        concepts.isEmpty() || result.isOffTopic() ? 0 : request.getMaxScore() * included.size() / concepts.size());
    result.setFeedback(missing.isEmpty() ? "[Mock] 필수 개념을 모두 포함했습니다." : "[Mock] 누락된 개념: " + String.join(", ", missing));
    return result;
  }

  private static String firstSentence(String text) {
    if (text == null) {
      return "";
    }
    int end = text.indexOf(". ");
    return end < 0 ? text : text.substring(0, end + 1);
  }

}
