/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package br.com.aplcurso.controller.livro;

import br.com.aplcurso.dao.GenericDAO;
import br.com.aplcurso.dao.LivroDAO;
import br.com.aplcurso.model.Livro;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author LENOVO
 */
@WebServlet(name = "LivroAlterar", urlPatterns = {"/LivroAlterar"})
public class LivroAlterar extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    response.setContentType("text/html;charset=iso-8859-1");

    try {

        int id_livro =
                Integer.parseInt(request.getParameter("id_livro"));

        String nomeLivro =
                request.getParameter("nomeLivro");

        Date dataPublicacao =
                java.sql.Date.valueOf(
                        request.getParameter("dataPublicacao"));

        String isbn =
                request.getParameter("isbn");

        String autor =
                request.getParameter("autor");

        String valorLivro =
                request.getParameter("valorLivro");

        // LOGS PARA TESTE
        System.out.println("ID: " + id_livro);
        System.out.println("Nome: " + nomeLivro);
        System.out.println("Autor: " + autor);
        System.out.println("ISBN: " + isbn);
        System.out.println("Data: " + dataPublicacao);
        System.out.println("Valor bruto: " + valorLivro);

        // Remove R$, pontos e ajusta vírgula
        valorLivro = valorLivro.replaceAll("[^0-9,]", "")
                                   .replace(".", "")
                                   .replace(",", ".")
                                   .trim();

        double valor =
                Double.parseDouble(valorLivro);

        System.out.println("Valor convertido: " + valor);

        Livro oLivro = new Livro();

        oLivro.setId_livro(id_livro);
        oLivro.setNomeLivro(nomeLivro);
        oLivro.setDataPublicacao(dataPublicacao);
        oLivro.setIsbn(isbn);
        oLivro.setAutor(autor);
        oLivro.setValorLivro(valor);

        GenericDAO dao = new LivroDAO();

        System.out.println("Chamando DAO alterar...");

        boolean retorno = dao.alterar(oLivro);

        System.out.println("Retorno DAO: " + retorno);

        if (retorno) {

            response.getWriter().print(1);

        } else {

            response.getWriter().print(0);

        }

    } catch (Exception ex) {

        System.out.println(
                "Erro ao alterar livro: "
                + ex.getMessage());

        ex.printStackTrace();

        response.getWriter().print(0);
    }
}

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
