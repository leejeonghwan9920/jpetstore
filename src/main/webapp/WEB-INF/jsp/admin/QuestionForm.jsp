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

<c:set var="base" value="${pageContext.request.contextPath}/admin/questions" />

<div id="BackLink">
    <a href="${base}?productId=${fn:escapeXml(questionForm.productId)}">문제 목록으로</a>
</div>
<div class="ClearFloat"></div>

<div id="Catalog" class="License LicenseAdmin">

    <c:choose>
        <c:when test="${question == null}"><h2>${fn:escapeXml(questionForm.productId)} 문제 직접 작성</h2></c:when>
        <c:otherwise><h2>문제 #${question.questionId} (${question.status.label})</h2></c:otherwise>
    </c:choose>

    <c:if test="${not empty message}">
        <p><b><c:out value="${message}" /></b></p>
    </c:if>
    <c:if test="${not empty errors}">
        <ul style="color: #c00; text-align: left;">
            <c:forEach var="error" items="${errors}">
                <li><c:out value="${error}" /></li>
            </c:forEach>
        </ul>
    </c:if>

    <c:if test="${question != null}">
        <div class="LicenseTableScroll"><table>
            <tr><th>상품</th><td>${question.productId}</td><th>분야</th><td>${question.area.label}</td></tr>
            <tr><th>생성 방식</th><td>${question.sourceType.label}</td><th>생성 일시</th><td><fmt:formatDate value="${question.createdAt}" pattern="yyyy-MM-dd HH:mm" /></td></tr>
            <tr><th>검수자</th><td><c:out value="${question.reviewedBy}" /></td><th>검수 일시</th><td><fmt:formatDate value="${question.reviewedAt}" pattern="yyyy-MM-dd HH:mm" /></td></tr>
            <tr><th>발행 일시</th><td><fmt:formatDate value="${question.publishedAt}" pattern="yyyy-MM-dd HH:mm" /></td><th>반려 사유</th><td><c:out value="${question.rejectReason}" /></td></tr>
        </table></div>
    </c:if>

    <c:choose>
        <c:when test="${editable}">
            <c:choose>
                <c:when test="${question == null}"><c:set var="formAction" value="${base}/new" /></c:when>
                <c:otherwise><c:set var="formAction" value="${base}/${question.questionId}" /></c:otherwise>
            </c:choose>
            <form action="${formAction}" method="post">
                <input type="hidden" name="productId" value="${fn:escapeXml(questionForm.productId)}" />
                <div class="LicenseTableScroll"><table>
                    <tr>
                        <th>근거 지식</th>
                        <td style="text-align: left;">
                            <select name="knowledgeId">
                                <c:forEach var="knowledge" items="${knowledgeList}">
                                    <option value="${knowledge.knowledgeId}" ${knowledge.knowledgeId == questionForm.knowledgeId ? 'selected' : ''}>
                                        #${knowledge.knowledgeId} [${knowledge.area.label}] <c:out value="${knowledge.title}" /></option>
                                </c:forEach>
                            </select>
                            <c:if test="${empty knowledgeList}">검증된 지식이 없습니다. 지식을 먼저 등록해 주세요.</c:if>
                        </td>
                    </tr>
                    <tr>
                        <th>유형 / 난이도 / 배점</th>
                        <td style="text-align: left;">
                            <select name="type">
                                <c:forEach var="type" items="${types}">
                                    <option value="${type}" ${type == questionForm.type ? 'selected' : ''}>${type.label}</option>
                                </c:forEach>
                            </select>
                            <select name="difficulty">
                                <c:forEach var="difficulty" items="${difficulties}">
                                    <option value="${difficulty}" ${difficulty == questionForm.difficulty ? 'selected' : ''}>${difficulty.label}</option>
                                </c:forEach>
                            </select>
                            <input type="number" name="points" min="1" max="100" value="${questionForm.points}" size="4" />점
                        </td>
                    </tr>
                    <tr>
                        <th>문제</th>
                        <td><textarea name="question" rows="3" cols="70"><c:out value="${questionForm.question}" /></textarea></td>
                    </tr>
                    <tr>
                        <th>선택지<br />(객관식만)</th>
                        <td style="text-align: left;">
                            1. <input type="text" name="option1" size="60" value="${fn:escapeXml(questionForm.option1)}" /><br />
                            2. <input type="text" name="option2" size="60" value="${fn:escapeXml(questionForm.option2)}" /><br />
                            3. <input type="text" name="option3" size="60" value="${fn:escapeXml(questionForm.option3)}" /><br />
                            4. <input type="text" name="option4" size="60" value="${fn:escapeXml(questionForm.option4)}" />
                        </td>
                    </tr>
                    <tr>
                        <th>정답</th>
                        <td style="text-align: left;">
                            <textarea name="answer" rows="2" cols="70"><c:out value="${questionForm.answer}" /></textarea><br />
                            객관식: 보기 번호(1~4) / OX: O 또는 X / 단답형: 허용 답안을 | 로 구분 / 서술형: 기준 답안
                        </td>
                    </tr>
                    <tr>
                        <th>필수 개념<br />(서술형만)</th>
                        <td style="text-align: left;">
                            <input type="text" name="keyConcepts" size="60" value="${fn:escapeXml(questionForm.keyConcepts)}" /><br />
                            | 로 구분. 근거 지식의 필수 개념 중에서 고릅니다.
                        </td>
                    </tr>
                    <tr>
                        <th>해설</th>
                        <td><textarea name="explanation" rows="2" cols="70"><c:out value="${questionForm.explanation}" /></textarea></td>
                    </tr>
                </table></div>
                <div class="FormActions"><input type="submit" value="${question == null ? '검수 대기로 등록' : '수정 저장'}" /></div>
            </form>
        </c:when>
        <c:otherwise>
            <div class="LicenseTableScroll"><table>
                <tr><th>유형 / 난이도 / 배점</th><td style="text-align: left;">${question.type.label} / ${question.difficulty.label} / ${question.points}점</td></tr>
                <tr><th>문제</th><td style="text-align: left;"><c:out value="${question.question}" /></td></tr>
                <c:if test="${not empty question.options}">
                    <tr><th>선택지</th><td style="text-align: left;">
                        <c:forEach var="option" items="${question.options}" varStatus="s">${s.count}. <c:out value="${option}" /><br /></c:forEach>
                    </td></tr>
                </c:if>
                <tr><th>정답</th><td style="text-align: left;"><c:forEach var="value" items="${question.answer}" varStatus="s"><c:if test="${!s.first}"> | </c:if><c:out value="${value}" /></c:forEach></td></tr>
                <c:if test="${not empty question.keyConcepts}">
                    <tr><th>필수 개념</th><td style="text-align: left;"><c:forEach var="value" items="${question.keyConcepts}" varStatus="s"><c:if test="${!s.first}"> | </c:if><c:out value="${value}" /></c:forEach></td></tr>
                </c:if>
                <tr><th>해설</th><td style="text-align: left;"><c:out value="${question.explanation}" /></td></tr>
            </table></div>
        </c:otherwise>
    </c:choose>

    <c:if test="${question != null}">
        <h3 class="SectionTitle">검수</h3>
        <c:choose>
            <c:when test="${question.status == 'DRAFT'}">
                <form action="${base}/${question.questionId}/reject" method="post" style="display: inline;">
                    반려 사유 <input type="text" name="rejectReason" size="40" />
                    <input type="submit" value="반려" />
                </form>
                <form action="${base}/${question.questionId}/publish" method="post" style="display: inline; margin-left: 2ex;">
                    <input type="submit" value="발행" />
                </form>
                <p>발행 전에 형식 검증을 다시 확인합니다. 수정한 내용은 먼저 "수정 저장"을 눌러 주세요.</p>
            </c:when>
            <c:when test="${question.status == 'PUBLISHED'}">
                <form action="${base}/${question.questionId}/retire" method="post">
                    <input type="submit" value="회수" />
                </form>
                <p>발행된 문제는 수정할 수 없습니다. 회수한 뒤 복사본을 만들어 수정해 주세요.</p>
            </c:when>
            <c:otherwise>
                <form action="${base}/${question.questionId}/copy" method="post">
                    <input type="submit" value="복사본 만들기" />
                </form>
                <p>복사본은 검수 대기 상태로 만들어지며, 수정한 뒤 다시 발행할 수 있습니다.</p>
            </c:otherwise>
        </c:choose>
    </c:if>

    <h3 class="SectionTitle">근거 지식</h3>
    <div class="LicenseTableScroll"><table>
        <c:forEach var="knowledge" items="${knowledgeList}">
            <tr>
                <th class="NoWrap">#${knowledge.knowledgeId}<br />${knowledge.area.label}</th>
                <td style="text-align: left;">
                    <b><c:out value="${knowledge.title}" /></b><br />
                    <c:out value="${knowledge.content}" /><br />
                    필수 개념: <c:forEach var="value" items="${knowledge.keyConcepts}" varStatus="s"><c:if test="${!s.first}"> | </c:if><c:out value="${value}" /></c:forEach>
                </td>
            </tr>
        </c:forEach>
    </table></div>

    <div class="PageEnd"></div>

</div>

<%@ include file="../common/IncludeBottom.jsp"%>
