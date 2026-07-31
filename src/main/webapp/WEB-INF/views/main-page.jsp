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
    <table class = "items">
        <tbody>
        <tr>
            <td id = "first-column-items">Вынести мусор</td>
            <td id = "second-column-items"><button id = "button-ok">&check;</button> | <button id = "button-delete">&times;</button></td>
        </tr>
        </tbody>
    </table>
    <table class = "items">
        <tbody>
        <tr>
            <td id = "first-column-items">Купить хлеба</td>
            <td id = "second-column-items"><button id = "button-ok">&check;</button> | <button id = "button-delete">&times;</button></td>
        </tr>
        </tbody>
    </table>
    <table class = "items">
        <tbody>
        <tr>
            <td id = "first-column-items">Забрать товары</td>
            <td id = "second-column-items"><button id = "button-ok">&check;</button> | <button id = "button-delete">&times;</button></td>
        </tr>
        </tbody>
    </table>
    <div class = "input">
        <center>
            <form id = "input-form">
                <label>
                    <input id = "add-new-item" type = "text" name = "addNewItem" placeholder="Введите название дела" autofocus>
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
