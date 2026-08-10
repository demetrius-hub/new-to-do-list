<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>ToDo List — Список дел</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/main-page.css">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/favicon.ico">
</head>
<body>
<div class = "container">
    <div class = "header">
        <table id = "table-header">
            <tbody>
            <tr>
                <td id = "td-table-header">
                    <img id = "logo" src="${pageContext.request.contextPath}/resources/images/logo.png">
                </td>
                <td>
                    <span id = "main-label">ToDo List</span>
                </td>
                <td id = "td-case-table-header">
                    <span id = "case-counter"><b>${numberOfActiveRecords}</b> не выполнено | <b>${numberOfDoneRecords}</b> выполнено</span>
                </td>
            </tr>
            </tbody>
        </table>
    </div>
    <hr id = "header-line">
    <div class = "filters">
        <form>
            <label>
                <input type = "radio" name = "filters-radio" value = "Все" checked>
                <span id = "radio-all">Все</span>
            </label>
            <label>
                <input type = "radio" name = "filters-radio" value = "Активные">
                <span>Активные</span>
            </label>
            <label>
                <input type = "radio" name = "filters-radio" value = "Выполненные">
                <span>Выполненные</span>
            </label>
            <input id = "button-apply" type = "submit" value="Принять">
        </form>
    </div>
    <c:choose>
        <c:when test="${not empty records}">
            <c:forEach items="${records}" var="record">
                <%--        <c:if test="${record.status == 'ACTIVE'}">--%>
                <table class = "items">
                    <tbody>
                    <tr>
                        <td id = "first-column-items"><span class = "${record.status == 'DONE' ? 'record_style_don' : ''}">${record.title}</span></td>
                        <td id = "second-column-items">
                            <form action = "${pageContext.request.contextPath}/make-record-done" method="post" class = "record__controls-form">
                                <input type="hidden" name="id" value = "${record.id}">
                                <button id = "button-ok" ${record.status == 'DONE' ? 'disabled' : ''}>&check;</button>
                            </form>
                        </td>
                        <td id = "third-column-items">
                            <form action="${pageContext.request.contextPath}/delete-record" method="post" class = "record__controls-form">
                                <input type="hidden" name="id" value = "${record.id}">
                                <button id = "button-delete">&times;</button>
                            </form>
                        </td>
                    </tr>
                    </tbody>
                </table>
                <%--        </c:if>--%>
            </c:forEach>
        </c:when>
        <c:otherwise>
            <span style="color:#cccccc">На данный момент у вас нет дел!</span>
        </c:otherwise>
    </c:choose>
    <div class = "input">
        <center>
            <form action = "${pageContext.request.contextPath}/add-record" method = "post" class = "input-form">
                <label>
                    <input id = "add-new-item" type = "text" name = "title" placeholder="Введите название дела" autofocus>
                </label>
                <input id = "button-add" type = "submit" value="Добавить">
            </form>
        </center>
    </div>
    <hr id = "bottom-line">
    <br>
</div>
</body>
</html>
