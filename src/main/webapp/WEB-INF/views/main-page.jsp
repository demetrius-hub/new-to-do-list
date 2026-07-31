<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>ToDo List — Список дел</title>
    <link rel="stylesheet" href="/resources/css/main-page.css">
<%--    <link rel="icon" href="favicon.ico">--%>
</head>
<body>
<div class = "container">
    <div class = "header">
        <span id = "main-label">ToDo List</span>
        <span id = "case-counter"><b>${numberOfActiveRecords}</b> не выполнено | <b>${numberOfDoneRecords}</b> выполнено</span>
    </div>
    <hr id = "header-line">
    <div class = "filters">
        <form>
            <label>
                <input type = "radio" name = "filters-radio" value = "Все" checked>
                Все
            </label>
            <label>
                <input type = "radio" name = "filters-radio" value = "Активные">
                Активные
            </label>
            <label>
                <input type = "radio" name = "filters-radio" value = "Выполненные">
                Выполненные
            </label>
            <input type = "submit" value="Принять">
        </form>
    </div>
    <table class = "items">
        <tbody>
        <tr>
            <td id = "first-column">Вынести мусор</td>
            <td>V | X</td>
        </tr>
        </tbody>
    </table>
    <table class = "items">
        <tbody>
        <tr>
            <td id = "first-column">Купить хлеба</td>
            <td>V | X</td>
        </tr>
        </tbody>
    </table>
    <table class = "items">
        <tbody>
        <tr>
            <td id = "first-column">Забрать товары</td>
            <td>V | X</td>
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
