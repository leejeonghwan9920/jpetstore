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
package org.mybatis.jpetstore.web.controllers;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import java.util.List;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.mybatis.jpetstore.domain.Category;
import org.mybatis.jpetstore.domain.KnowledgeArea;
import org.mybatis.jpetstore.domain.Product;
import org.mybatis.jpetstore.domain.Question;
import org.mybatis.jpetstore.domain.QuestionStatus;
import org.mybatis.jpetstore.domain.QuestionType;
import org.mybatis.jpetstore.service.CatalogService;
import org.mybatis.jpetstore.service.QuestionCoverage;
import org.mybatis.jpetstore.service.QuestionReviewService;
import org.springframework.ui.ExtendedModelMap;

@ExtendWith(MockitoExtension.class)
class AdminQuestionControllerTest {
  @Mock
  private QuestionReviewService review;
  @Mock
  private CatalogService catalog;
  @InjectMocks
  private AdminQuestionController controller;

  private final Product fish = product("FI-FW-02", "FISH");
  private final Product dog = product("K9-DL-01", "DOGS");
  private final Question fishQuestion = question("FI-FW-02");
  private final Question dogQuestion = question("K9-DL-01");

  @BeforeEach
  void data() {
    when(catalog.getCategoryList()).thenReturn(List.of(category("FISH"), category("DOGS")));
    when(review.getCoverageList()).thenReturn(
        List.of(new QuestionCoverage("FI-FW-02", "Goldfish"), new QuestionCoverage("K9-DL-01", "Dalmation")));
    when(review.searchQuestions(any(), any(), any(), any())).thenReturn(List.of(fishQuestion, dogQuestion));
  }

  @Test
  void defaultsToFishAndFiltersBothCoverageAndQuestions() {
    when(catalog.getProductListByCategory("FISH")).thenReturn(List.of(fish));
    ExtendedModelMap model = new ExtendedModelMap();
    assertThat(controller.list(null, null, null, null, null, model)).isEqualTo("admin/QuestionList");
    assertThat(model.get("selectedCategory")).isEqualTo("FISH");
    assertThat(model.get("questionList")).isEqualTo(List.of(fishQuestion));
    assertThat((List<?>) model.get("coverageList")).singleElement().isInstanceOfSatisfying(QuestionCoverage.class,
        coverage -> assertThat(coverage.getProductId()).isEqualTo("FI-FW-02"));
  }

  @Test
  void existingProductLinksInferTheirOwnCategory() {
    when(catalog.getProduct("K9-DL-01")).thenReturn(dog);
    when(catalog.getProductListByCategory("DOGS")).thenReturn(List.of(dog));
    ExtendedModelMap model = new ExtendedModelMap();
    controller.list("K9-DL-01", null, null, null, null, model);
    assertThat(model.get("selectedCategory")).isEqualTo("DOGS");
    assertThat(model.get("selectedProductId")).isEqualTo("K9-DL-01");
    assertThat(model.get("questionList")).isEqualTo(List.of(dogQuestion));
  }

  @Test
  void switchingCategoryClearsAnUnrelatedProduct() {
    when(catalog.getProduct("K9-DL-01")).thenReturn(dog);
    when(catalog.getProductListByCategory("FISH")).thenReturn(List.of(fish));
    ExtendedModelMap model = new ExtendedModelMap();
    controller.list("K9-DL-01", null, null, null, "FISH", model);
    assertThat(model.get("selectedProductId")).isNull();
    assertThat(model.get("questionList")).isEqualTo(List.of(fishQuestion));
    verify(review).searchQuestions(null, null, null, null);
  }

  @Test
  void categoryFilteringKeepsAreaTypeAndStatusFilters() {
    when(catalog.getProductListByCategory("DOGS")).thenReturn(List.of(dog));
    ExtendedModelMap model = new ExtendedModelMap();
    controller.list(null, KnowledgeArea.RESPONSIBILITY, QuestionType.ESSAY, QuestionStatus.DRAFT, "DOGS", model);
    verify(review).searchQuestions(null, KnowledgeArea.RESPONSIBILITY, QuestionType.ESSAY, QuestionStatus.DRAFT);
    assertThat(model.get("questionList")).isEqualTo(List.of(dogQuestion));
  }

  private static Product product(String id, String category) {
    Product value = new Product();
    value.setProductId(id);
    value.setCategoryId(category);
    return value;
  }

  private static Category category(String id) {
    Category value = new Category();
    value.setCategoryId(id);
    return value;
  }

  private static Question question(String productId) {
    Question value = new Question();
    value.setProductId(productId);
    return value;
  }
}
