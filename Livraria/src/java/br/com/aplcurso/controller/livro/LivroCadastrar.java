/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package br.com.aplcurso.controller.livro;

import br.com.aplcurso.dao.LivroDAO;
import br.com.aplcurso.model.Livro;
import br.com.aplcurso.utils.IsbnValidador;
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
@WebServlet(name = "LivroCadastrar", urlPatterns = {"/LivroCadastrar"})
public class LivroCadastrar extends HttpServlet {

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
        try{
            
            LivroDAO dao = new LivroDAO();
            
            int id_livro = Integer.parseInt(request.getParameter("id_livro"));
            String nomeLivro = request.getParameter("nomeLivro");
            Date dataPublicacao = java.sql.Date.valueOf(request.getParameter("dataPublicacao"));
            String isbn = request.getParameter("isbn");
            String autor = request.getParameter("autor");
            String valorLivro = request.getParameter("valorLivro");
            // Remove "R$", espaços e pontos de milhar, e troca a vírgula por ponto
            valorLivro = valorLivro.replace("R$", "")     // remove "R$"
                           .replace(".", "")       // remove ponto de milhar
                           .replace(",", ".")      // troca vírgula decimal por ponto
                           .trim();                // remove espaços extras

            double valor = Double.parseDouble(valorLivro);
            
            //Tratamento para o CPF
            if (!IsbnValidador.isISBN(isbn)){
                //verifica se cpf é valido
                response.getWriter().write("3");
            } else if (dao.isbnExiste(isbn) && id_livro == 0){
            response.getWriter().write("4");
            } else if (nomeLivro.isEmpty() || nomeLivro.isBlank() || valor <= 0 || 
                       autor.isBlank() || autor.isEmpty()) {
                //verifica inconsistencias em outros atributos do cadastro
                response.getWriter().write("5");
            } else {
                //passou nas validacoes - grava dados
                Livro oLivro = new Livro();
                oLivro.setId_livro(id_livro);
                oLivro.setNomeLivro(nomeLivro);
                oLivro.setAutor(autor);
                oLivro.setIsbn(isbn);
                oLivro.setDataPublicacao(dataPublicacao);
                oLivro.setValorLivro(valor);

                if (dao.cadastrar(oLivro)){
                    response.getWriter().write("1");               
                } else {
                    response.getWriter().write("0");
                }
            }
        } catch (Exception ex){
             System.out.println("Problemas no Servlet ao cadastrar Usuario! Erro: " + ex.getMessage());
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
