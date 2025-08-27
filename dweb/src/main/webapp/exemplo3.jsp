<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
	<body>
		<h1>${msg}</h1>
		<ul>
			<c:forEach var="c" items="contatos">
				<li>${c.nome}</li>
			</c:forEach>
		</ul>
		<a href="exemplo2.jsp">[novo]</a>
	</body>
</html>