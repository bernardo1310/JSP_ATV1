<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head><title>Cadastro de Informações</title></head>
<body>
    <h2>Cadastrar Informações</h2>
    <form action="informacoes" method="post">
        Nome: <input type="text" name="nome" required><br>
        Autor: <input type="text" name="autor" required><br>
        Gênero: <input type="text" name="genero" required><br>
        Ano: <input type="number" name="ano" required><br>
        Editora: <input type="text" name="editora" required><br>
        Resumo: <textarea name="resumoAba"></textarea><br>
        <button type="submit">Salvar</button>
    </form>
    <br>
    <a href="informacoes">Ver Lista</a>
</body>
</html>
