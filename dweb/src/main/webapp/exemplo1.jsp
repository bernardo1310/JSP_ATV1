<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Formulário de Contato</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
        height: 100vh;
        background: linear-gradient(120deg, #12ebd15, #acb0e100);
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 20px;
    }

    form {
        background: #ffffff;
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        width: 100%;
        max-width: 500px;
    }

    h1 {
        text-align: center;
        color: #333;
        margin-bottom: 30px;
    }

    input[type="text"],
    input[name="nome"],
    input[name="idade"],
    input[name="endereco"],
    textarea {
        width: 100%;
        padding: 12px 15px;
        margin: 10px 0;
        border: none;
        border-radius: 8px;
        background: #f1f1f1;
        box-shadow: inset 2px 2px 5px rgba(0,0,0,0.1), inset -2px -2px 5px rgba(255,255,255,0.7);
        transition: 0.3s;
        font-size: 16px;
    }

    input:focus,
    textarea:focus {
        background: #e0f7fa;
        outline: none;
        box-shadow: 0 0 8px rgba(0, 150, 136, 0.4);
    }

    textarea {
        resize: vertical;
        min-height: 100px;
    }

    .radio-group {
        display: flex;
        justify-content: space-around;
        margin: 15px 0;
    }

    .radio-group label {
        font-size: 16px;
        color: #555;
    }

    input[type="radio"] {
        margin-right: 8px;
    }

    input[type="submit"] {
        width: 100%;
        padding: 15px;
        margin-top: 20px;
        border: none;
        border-radius: 8px;
        background: linear-gradient(145deg, #00bcd4, #009688);
        color: white;
        font-size: 18px;
        cursor: pointer;
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        transition: 0.3s ease;
    }

    input[type="submit"]:hover {
        background: linear-gradient(145deg, #009688, #00796b);
        transform: translateY(-2px);
        box-shadow: 0 8px 20px rgba(0,0,0,0.3);
    }
</style>
</head>
<body>
    <form action="ContatoServlet" method="post">
        <h1>Formulário de Contato</h1>
        <input type="text" name="nome" placeholder="Digite seu Nome" />
        <input type="text" name="idade" placeholder="Digite sua Idade" />
        <input type="text" name="endereco" placeholder="Digite seu Endereço" />
        
        <div class="radio-group">
            <label><input type="radio" name="sexo" value="Macho" />Macho</label>
            <label><input type="radio" name="sexo" value="Femea" />Fêmea</label>
        </div>
        
        <textarea name="mensagem" cols="40" rows="10" placeholder="Digite sua Mensagem..."></textarea>
        <input type="submit" value="Salvar" />
    </form>
</body>
</html>
