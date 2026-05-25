package br.com.aplcurso.dao;

import br.com.aplcurso.model.Livro;
import br.com.aplcurso.utils.SingleConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class LivroDAO implements GenericDAO {

    private Connection conexao;

    public LivroDAO() throws Exception {
        conexao = SingleConnection.getConnection();
    }

        @Override
    public Boolean cadastrar(Object objeto) {
        Livro oLivro = (Livro) objeto;
        Boolean retorno=false;
        if (oLivro.getId_livro()== 0) {
            retorno = this.inserir(oLivro);
        }else{
            retorno = this.alterar(oLivro);
        }
        return retorno;
    }

    @Override
    public Boolean inserir(Object objeto) {
        Livro oLivro = (Livro) objeto;
        PreparedStatement stmt = null;
        String sql = "insert into livro (nomeLivro,autor, isbn, dataPublicacao, valorLivro) "
                + "values (?,?,?,?,?)";  
        
        try {
            stmt = conexao.prepareStatement(sql);
            stmt.setString(1, oLivro.getNomeLivro());        
            stmt.setString(2, oLivro.getAutor());
            stmt.setString(3, oLivro.getIsbn());
            stmt.setDate(4,new java.sql.Date(oLivro.getDataPublicacao().getTime()));
            stmt.setDouble(5, oLivro.getValorLivro());
            stmt.executeUpdate();
            conexao.commit();
            return true;
        } catch (Exception ex) {
            try {
                System.out.println("Problemas ao cadastrar o Livro! Erro: "+ex.getMessage());
                ex.printStackTrace();
                conexao.rollback();
            } catch (SQLException e) {
                System.out.println("Erro:"+e.getMessage());
                e.printStackTrace();
            }
            return false;
        } 
    }
    @Override
    public Boolean alterar(Object objeto) {
        Livro oLivro = (Livro) objeto;
        PreparedStatement stmt = null;
        String sql = "update livro set nomeLivro=?, autor=?, isbn=?, dataPublicacao=?, valorLivro=? "
                + "where id_livro=?";  
        try {
            stmt = conexao.prepareStatement(sql);
            stmt.setString(1, oLivro.getNomeLivro());        
            stmt.setString(2, oLivro.getAutor());
            stmt.setString(3, oLivro.getIsbn());
            stmt.setDate(4,new java.sql.Date(oLivro.getDataPublicacao().getTime()));
            stmt.setDouble(5, oLivro.getValorLivro());
            stmt.setInt(6, oLivro.getId_livro());
            System.out.println(oLivro.getId_livro());
            stmt.executeUpdate();
            conexao.commit();
            return true;
        } catch (Exception ex) {
            try {
                System.out.println("Problemas ao alterar o Livro! Erro: "+ex.getMessage());
                ex.printStackTrace();
                conexao.rollback();
            } catch (SQLException e) {
                System.out.println("Erro:"+e.getMessage());
                e.printStackTrace();
            }
            return false;
        } 
    }

    @Override
    public Boolean excluir(int numero) {
        PreparedStatement stmt = null;
        String sql = "delete from livro where id_livro=?";  
        try {
            stmt = conexao.prepareStatement(sql);
            stmt.setInt(1, numero);
            stmt.executeUpdate();
            conexao.commit();
            return true;
        } catch (Exception ex) {
            try {
                System.out.println("Problemas ao excluir o Livro! Erro: "+ex.getMessage());
                ex.printStackTrace();
                conexao.rollback();
            } catch (SQLException e) {
                System.out.println("Erro:"+e.getMessage());
                e.printStackTrace();
            }
            return false;
        }  
    }

    @Override
    public Object carregar(int numero) {
        String sql = "Select * from livro where id_livro=?";
        Livro oLivro = null;
        
        try (PreparedStatement stmt = conexao.prepareStatement(sql)) 
        {
            stmt.setInt(1, numero);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                oLivro = new Livro();                
                oLivro.setId_livro(rs.getInt("id_livro"));
                oLivro.setNomeLivro(rs.getString("nomeLivro"));
                oLivro.setIsbn(rs.getString("isbn"));
                oLivro.setAutor(rs.getString("autor"));
                oLivro.setValorLivro(rs.getDouble("valorLivro"));
                oLivro.setDataPublicacao(rs.getDate("dataPublicacao"));
            }
            
            return oLivro;
            
        } catch (SQLException ex) {
            System.out.println("Erro ao listar livro: " + ex.getMessage());
            ex.printStackTrace();
        }
        
        return oLivro;
    }


    @Override
    public List<Object> listar() {

        List<Object> resultado = new ArrayList<>();
        String sql = "SELECT * FROM livro ORDER BY id_livro";

        try (PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Livro oLivro = new Livro();
                oLivro.setId_livro(rs.getInt("id_livro"));
                oLivro.setNomeLivro(rs.getString("nomeLivro"));
                oLivro.setIsbn(rs.getString("isbn"));
                oLivro.setAutor(rs.getString("autor"));
                oLivro.setDataPublicacao(rs.getDate("dataPublicacao"));
                oLivro.setValorLivro(rs.getDouble("valorLivro"));

                resultado.add(oLivro);
            }

        } catch (SQLException ex) {
            System.out.println("Erro ao listar Livros: " + ex.getMessage());
            ex.printStackTrace();
        }

        return resultado;
    }

    public boolean isbnExiste(String isbn) {

        String sql = "SELECT COUNT(*) AS quantidade_ISNB FROM livro WHERE isbn = ?";

        try (PreparedStatement stmt = conexao.prepareStatement(sql)) {

            stmt.setString(1, isbn);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return rs.getInt("quantidade_ISNB") > 0;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }
}
