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

<div id="BackLink"><a href="${pageContext.request.contextPath}/catalog/viewProduct?productId=${product.productId}">상품으로 돌아가기</a></div>
<div class="ClearFloat"></div>
<div id="Catalog">
    <h2><c:out value="${product.name}" /> Pet License 학습</h2>
    <p>위험도: <c:out value="${policy.riskLevel.label}" /> / 합격 기준: ${policy.passScore}점</p>
    <c:if test="${policy.riskLevel == 'HIGH_RISK'}">
        <p class="messages">가정 사육의 어려움과 필요한 전문 시설을 먼저 확인해 주세요.</p>
    </c:if>
    <c:forEach var="area" items="${knowledgeByArea}">
        <h3 class="SectionTitle"><c:out value="${area.key.label}" /></h3>
        <table>
            <tr><th>학습 주제</th><th>내용</th><th>출처</th></tr>
            <c:forEach var="knowledge" items="${area.value}">
                <tr>
                    <td><c:choose><c:when test="${knowledge.importance == 'HIGH'}"><strong><c:out value="${knowledge.title}" /> (중요)</strong></c:when><c:otherwise><c:out value="${knowledge.title}" /></c:otherwise></c:choose></td>
                    <td><c:out value="${knowledge.content}" /></td>
                    <td><c:out value="${knowledge.source}" /></td>
                </tr>
            </c:forEach>
        </table>
    </c:forEach>
    <c:choose>
        <c:when test="${not empty activeExam}">
            <p><a class="Button" href="${pageContext.request.contextPath}/license/exam?examId=${activeExam.examId}">진행 중인 시험 보기</a></p>
        </c:when>
        <c:when test="${not empty blockReason}"><p><c:out value="${blockReason}" /></p></c:when>
        <c:when test="${empty studyLog}">
            <form method="post" action="${pageContext.request.contextPath}/license/study/complete">
                <input type="hidden" name="productId" value="<c:out value='${product.productId}' />" />
                <input type="hidden" name="licenseToken" value="${licenseToken}" />
                <input class="Button" type="submit" value="학습 완료" />
            </form>
        </c:when>
        <c:otherwise>
            <p>학습을 완료했습니다. 모든 문제에 답변한 뒤 제출해 주세요.</p>
            <form method="post" action="${pageContext.request.contextPath}/license/exam/start">
                <input type="hidden" name="productId" value="<c:out value='${product.productId}' />" />
                <input type="hidden" name="licenseToken" value="${licenseToken}" />
                <input class="Button" type="submit" value="시험 시작" />
            </form>
        </c:otherwise>
    </c:choose>
    <c:if test="${not empty history}">
        <h3 class="SectionTitle">응시 이력 (${history.size()}회)</h3>
        <table>
            <tr><th>응시 일시</th><th>상태</th><th>점수</th><th>결과</th></tr>
            <c:forEach var="previous" items="${history}">
                <tr><td><fmt:formatDate value="${previous.startedAt}" pattern="yyyy-MM-dd HH:mm" timeZone="Asia/Seoul" /></td><td><c:out value="${previous.status.label}" /></td><td><c:out value="${previous.totalScore}" /></td><td><a href="${pageContext.request.contextPath}/license/result?examId=${previous.examId}">상세 보기</a></td></tr>
            </c:forEach>
        </table>
    </c:if>
</div>
<div class="PageEnd"></div>
<%@ include file="../common/IncludeBottom.jsp"%>
