package br.com.bernardo.dweb;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.LinkedList;

/**
 * Servlet implementation class ContatoServlet
 */
@WebServlet("/ContatoServlet")
public class ContatoServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ContatoServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}
	
	protected void processRequest(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		response.setContentType("text/html;charset=UTF-8");
		//pegar dados do post
		Contato c = new Contato();
		int idade = Integer.parseInt(request.getParameter("idade"));
		c.setNome(request.getParameter("nome"));
		c.setIdade(idade);
		c.setSexo(request.getParameter("sexo"));
		c.setEndereco(request.getParameter("endereco"));
		c.setMensagem(request.getParameter("mensagem"));
		
		LinkedList<Contato> contatos = new LinkedList();
		if(request.getSession().getAttribute("contatos")!=null) {
			contatos = (LinkedList<Contato>) request.getSession().getAttribute("contatos");
		}
		contatos.add(c);
		request.getSession().setAttribute("contatos", contatos);
		
		request.getRequestDispatcher("exemplo3.jsp").forward(request,  response);
		
	}

}
