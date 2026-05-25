/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package br.com.aplcurso.model;

import java.util.Date;
import java.util.Objects;

public class Livro {
    private int id_livro;
    private String nomeLivro;
    private Date dataPublicacao;
    private String isbn;
    private String autor;
    private double valorLivro;

    public Livro(int id_livro, String nomeLivro, Date dataPublicacao, String isbn, String autor, double valorLivro) {
        this.id_livro = id_livro;
        this.nomeLivro = nomeLivro;
        this.dataPublicacao = dataPublicacao;
        this.isbn = isbn;
        this.autor = autor;
        this.valorLivro = valorLivro;
    }

    public Livro() {
        this.id_livro = 0;
        this.nomeLivro = "";
        this.dataPublicacao = null;
        this.isbn = "";
        this.autor = "";
        this.valorLivro = 0;
    }

    public int getId_livro() {
        return id_livro;
    }

    public void setId_livro(int id_livro) {
        this.id_livro = id_livro;
    }

    public String getNomeLivro() {
        return nomeLivro;
    }

    public void setNomeLivro(String nomeLivro) {
        this.nomeLivro = nomeLivro;
    }

    public Date getDataPublicacao() {
        return dataPublicacao;
    }

    public void setDataPublicacao(Date dataPublicacao) {
        this.dataPublicacao = dataPublicacao;
    }

    public String getIsbn() {
        return isbn;
    }

    public void setIsbn(String isbn) {
        this.isbn = isbn;
    }

    public String getAutor() {
        return autor;
    }

    public void setAutor(String autor) {
        this.autor = autor;
    }

    public double getValorLivro() {
        return valorLivro;
    }

    public void setValorLivro(double valorLivro) {
        this.valorLivro = valorLivro;
    }

    @Override
    public int hashCode() {
        int hash = 7;
        hash = 59 * hash + this.id_livro;
        hash = 59 * hash + Objects.hashCode(this.isbn);
        return hash;
    }

    @Override
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null) {
            return false;
        }
        if (getClass() != obj.getClass()) {
            return false;
        }
        final Livro other = (Livro) obj;
        if (this.id_livro != other.id_livro) {
            return false;
        }
        return Objects.equals(this.isbn, other.isbn);
    }

    public int getId() {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
    
    
}
