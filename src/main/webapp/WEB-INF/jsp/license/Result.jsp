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

<div id="BackLink"><a href="${pageContext.request.contextPath}/license/study?productId=${exam.productId}">학습 및 응시 이력 보기</a></div>
<div class="ClearFloat"></div>
<div id="Catalog">
    <h2><c:out value="${product.name}" /> Pet License 결과</h2>
    <c:choose>
        <c:when test="${exam.status != 'DONE'}">
            <p>채점 대기 중입니다. 제출한 답변은 저장되어 있습니다.</p>
            <form method="post" action="${pageContext.request.contextPath}/license/exam/regrade">
                <input type="hidden" name="examId" value="${exam.examId}" />
                <input type="hidden" name="licenseToken" value="${licenseToken}" />
                <input class="Button" type="submit" value="채점 다시 요청" />
            </form>
        </c:when>
        <c:otherwise>
            <p><strong><c:out value="${exam.result.label}" /> · ${exam.totalScore} / 100점</strong> (합격 기준 ${exam.passScore}점)</p>
            <c:if test="${exam.result == 'FAIL'}"><p>재응시 가능 일시: <fmt:formatDate value="${exam.retryAvailableAt}" pattern="yyyy-MM-dd HH:mm" timeZone="Asia/Seoul" /></p></c:if>
            <table>
                <tr><th>분야</th><th>점수</th><th>학습 안내</th></tr>
                <c:forEach var="area" items="${scores}"><tr><td><c:out value="${area.key.label}" /></td><td>${area.value} / ${maxima[area.key]}</td><td><c:if test="${weakAreas[area.key]}">취약 분야 · 다시 학습해 주세요.</c:if></td></tr></c:forEach>
            </table>
            <c:forEach var="question" items="${questions}">
                <c:set var="answer" value="${answers[question.examQuestionId]}" />
                <table>
                    <tr><th colspan="2">${question.seq}번 · ${answer.score} / ${question.points}점</th></tr>
                    <tr><td>문제</td><td><c:out value="${question.question}" /></td></tr>
                    <c:if test="${not empty question.options}"><tr><td>선택지</td><td><c:forEach var="option" items="${question.options}" varStatus="s">${s.count}. <c:out value="${option}" /><br /></c:forEach></td></tr></c:if>
                    <tr><td>제출 답변</td><td><c:out value="${answer.userAnswer}" /></td></tr>
                    <tr><td>정답 / 기준 답안</td><td><c:forEach var="accepted" items="${question.answer}"><c:out value="${accepted}" /><br /></c:forEach></td></tr>
                    <tr><td>포함한 개념</td><td><c:forEach var="concept" items="${answer.includedConcepts}"><c:out value="${concept}" /> </c:forEach></td></tr>
                    <tr><td>누락한 개념</td><td><c:forEach var="concept" items="${answer.missingConcepts}"><c:out value="${concept}" /> </c:forEach></td></tr>
                    <tr><td>피드백</td><td><c:out value="${answer.feedback}" /></td></tr>
                    <tr><td>해설</td><td><c:out value="${question.explanation}" /></td></tr>
                </table>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>
<div class="PageEnd"></div>
<%@ include file="../common/IncludeBottom.jsp"%>
