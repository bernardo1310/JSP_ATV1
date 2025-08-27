<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head><title>Lista de Informações</title></head>
<body>
    <h2>Lista de Informações</h2>

    <c:choose>
        <c:when test="${empty lista}">
            <p>Lista vazia</p>
        </c:when>
        <c:otherwise>
            <table border="1">
                <tr>
                    <th>Nome</th>
                    <th>Autor</th>
                    <th>Gênero</th>
                    <th>Ano</th>
                    <th>Editora</th>
                    <th>Resumo</th>
                </tr>
                <c:forEach var="info" items="${lista}">
                    <tr>
                        <td>${info.nome}</td>
                        <td>${info.autor}</td>
                        <td>${info.genero}</td>
                        <td>${info.ano}</td>
                        <td>${info.editora}</td>
                        <td>${info.resumoAba}</td>
                    </tr>
                </c:forEach>
            </table>
        </c:otherwise>
    </c:choose>

    <br>
    <a href="formulario.jsp">Cadastrar novo</a>
</body>
</html>
