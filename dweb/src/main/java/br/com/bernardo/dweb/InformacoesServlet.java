package br.com.bernardo.dweb;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/informacoes")
public class InformacoesServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private List<Informacoes> lista = new ArrayList<>();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("lista", lista);
        RequestDispatcher dispatcher = request.getRequestDispatcher("lista.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String nome = request.getParameter("nome");
        String autor = request.getParameter("autor");
        String genero = request.getParameter("genero");
        int ano = Integer.parseInt(request.getParameter("ano"));
        String editora = request.getParameter("editora");
        String resumo = request.getParameter("resumoAba");

        Informacoes info = new Informacoes(nome, autor, genero, ano, editora, resumo);
        lista.add(info);

        response.sendRedirect("informacoes");
    }
}
