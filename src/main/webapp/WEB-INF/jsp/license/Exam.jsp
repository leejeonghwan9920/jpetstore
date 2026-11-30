<%--

       Copyright 2010-2026 the original author or authors.

       Licensed under the Apache License, Version 2.0 (the "License");
       you may not use this file except in compliance with the License.
       You may obtain a copy of the License at

          https://www.apache.org/licenses/LICENSE-2.0

       Unless required by applicable law or agreed to in writing, software
       distributed under the License is distributed on an "AS IS" BASIS,
       WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
       See the License for the specific language governing permissions and
       limitations under the License.

--%>
<%@ page pageEncoding="UTF-8"%>
<%@ include file="../common/IncludeTop.jsp"%>

<div id="BackLink"><a href="${pageContext.request.contextPath}/license/study?productId=${product.productId}">학습 자료 보기</a></div>
<div class="ClearFloat"></div>
<div id="Catalog">
    <h2><c:out value="${product.name}" /> Pet License 시험</h2>
    <p>전체 ${questions.size()}문제 / 총 100점 / 합격 기준 ${exam.passScore}점</p>
    <p>모든 문제에 답변해 주세요. 제출 후에는 답변을 수정할 수 없습니다.</p>
    <form method="post" action="${pageContext.request.contextPath}/license/exam/submit" accept-charset="UTF-8">
        <input type="hidden" name="examId" value="${exam.examId}" />
        <input type="hidden" name="licenseToken" value="${licenseToken}" />
        <c:forEach var="question" items="${questions}">
            <table>
                <tr><th>${question.seq} / ${questions.size()} · <c:out value="${question.area.label}" /> · <c:out value="${question.type.label}" /> · ${question.points}점</th></tr>
                <tr><td><c:out value="${question.question}" /></td></tr>
                <tr><td>
                    <c:choose>
                        <c:when test="${question.type == 'MULTIPLE_CHOICE'}">
                            <c:forEach var="option" items="${question.options}" varStatus="optionStatus">
                                <p><label><input type="radio" name="answer_${question.examQuestionId}" value="${optionStatus.count}" required="required" /> ${optionStatus.count}. <c:out value="${option}" /></label></p>
                            </c:forEach>
                        </c:when>
                        <c:when test="${question.type == 'OX'}">
                            <label><input type="radio" name="answer_${question.examQuestionId}" value="O" required="required" /> O</label>
                            <label><input type="radio" name="answer_${question.examQuestionId}" value="X" required="required" /> X</label>
                        </c:when>
                        <c:otherwise><textarea name="answer_${question.examQuestionId}" rows="4" cols="60" maxlength="4000" required="required" aria-label="${question.seq}번 답변"></textarea></c:otherwise>
                    </c:choose>
                </td></tr>
            </table>
        </c:forEach>
        <input class="Button" type="submit" value="답변 제출 및 채점" />
    </form>
</div>
<div class="PageEnd"></div>
<%@ include file="../common/IncludeBottom.jsp"%>
