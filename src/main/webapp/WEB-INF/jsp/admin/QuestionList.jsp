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
<%@ include file="../common/IncludeTop.jsp"%>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/license.css?v=20261202-5" />
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<div id="Catalog" class="License LicenseAdmin LicenseAdminList">

    <header class="LicenseHeading"><p class="LicenseEyebrow">PET LICENSE · 관리자</p><h2>문제 은행</h2><p class="LicenseLead">문제를 검수하고 시험에 발행합니다.</p></header>

    <h3 class="SectionTitle">상품별 발행 현황</h3>
    <p>실제 시험 출제 규칙(지식 4분야, 분야별 문항 수, 위험도별 책임구매 문항)으로 확인합니다.</p>
    <div class="LicenseTableScroll"><table class="LicenseCoverage">
        <tr>
            <th>상품</th>
            <th>발행 문제</th>
            <c:forEach var="area" items="${areas}">
                <th>${area.label}</th>
            </c:forEach>
            <th>배점 합계</th>
            <th>상태</th>
        </tr>
        <c:forEach var="coverage" items="${coverageList}">
            <tr>
                <td><a href="${pageContext.request.contextPath}/admin/questions?productId=${coverage.productId}">${coverage.productId}</a>
                    <c:out value="${coverage.productName}" /></td>
                <td class="NoWrap">${coverage.questionCount}개</td>
                <c:forEach var="area" items="${areas}">
                    <td class="NoWrap">${coverage.areaPoints[area]}점</td>
                </c:forEach>
                <td>${coverage.totalPoints}점</td>
                <td>
                    <c:choose>
                        <c:when test="${coverage.ready}"><span class="LicenseStatus">출제 가능</span></c:when>
                        <c:otherwise><span class="LicenseStatus LicenseStatusPending">준비 중</span><p class="LicensePreparationIssues"><c:out value="${coverage.preparationIssue}" /></p></c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </c:forEach>
    </table></div>

    <h3 class="SectionTitle">문제 목록</h3>
    <form action="${pageContext.request.contextPath}/admin/questions" method="get" class="LicenseAdminFilters">
        상품
        <select name="productId">
            <option value="">전체</option>
            <c:forEach var="coverage" items="${coverageList}">
                <option value="${coverage.productId}" ${coverage.productId == param.productId ? 'selected' : ''}>
                    ${coverage.productId} <c:out value="${coverage.productName}" /></option>
            </c:forEach>
        </select>
        분야
        <select name="area">
            <option value="">전체</option>
            <c:forEach var="area" items="${areas}">
                <option value="${area}" ${area.name() == param.area ? 'selected' : ''}>${area.label}</option>
            </c:forEach>
        </select>
        유형
        <select name="type">
            <option value="">전체</option>
            <c:forEach var="type" items="${types}">
                <option value="${type}" ${type.name() == param.type ? 'selected' : ''}>${type.label}</option>
            </c:forEach>
        </select>
        상태
        <select name="status">
            <option value="">전체</option>
            <c:forEach var="status" items="${statuses}">
                <option value="${status}" ${status.name() == param.status ? 'selected' : ''}>${status.label}</option>
            </c:forEach>
        </select>
        <input type="submit" value="조회" />
    </form>

    <c:if test="${not empty param.productId}">
        <p class="ActionRow"><b>${fn:escapeXml(param.productId)} 문제 추가</b>
            <a class="Button" href="${pageContext.request.contextPath}/admin/questions/new?productId=${fn:escapeXml(param.productId)}">직접 작성</a>
            <a class="Button" href="${pageContext.request.contextPath}/admin/questions/generate?productId=${fn:escapeXml(param.productId)}">AI 초안 생성</a></p>
    </c:if>

    <div class="LicenseTableScroll"><table>
        <tr>
            <th>ID</th>
            <th>상품</th>
            <th>분야</th>
            <th>유형</th>
            <th>난이도</th>
            <th>배점</th>
            <th>문제</th>
            <th>상태</th>
            <th>생성</th>
        </tr>
        <c:forEach var="question" items="${questionList}">
            <tr>
                <td class="NoWrap"><a href="${pageContext.request.contextPath}/admin/questions/${question.questionId}">#${question.questionId}</a></td>
                <td class="NoWrap">${question.productId}</td>
                <td class="NoWrap">${question.area.label}</td>
                <td class="NoWrap">${question.type.label}</td>
                <td class="NoWrap">${question.difficulty.label}</td>
                <td class="NoWrap">${question.points}</td>
                <td style="text-align: left;">
                    <a href="${pageContext.request.contextPath}/admin/questions/${question.questionId}">
                        <c:out value="${fn:length(question.question) > 40 ? fn:substring(question.question, 0, 40).concat('...') : question.question}" /></a>
                </td>
                <td class="NoWrap">${question.status.label}</td>
                <td class="NoWrap">${question.sourceType.label}<br /><fmt:formatDate value="${question.createdAt}" pattern="yyyy-MM-dd HH:mm" /></td>
            </tr>
        </c:forEach>
        <c:if test="${empty questionList}">
            <tr>
                <td colspan="9">조건에 맞는 문제가 없습니다.</td>
            </tr>
        </c:if>
    </table></div>

    <div class="PageEnd"></div>

</div>

<%@ include file="../common/IncludeBottom.jsp"%>
