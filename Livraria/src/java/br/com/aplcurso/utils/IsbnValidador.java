/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package br.com.aplcurso.utils;

/**
 *
 * @author LENOVO
 */
public class IsbnValidador {
    public static boolean isISBN(String isbn) {
    isbn = isbn.replaceAll("[^\\d]", "");
    if (isbn.length() != 13 || isbn.matches("(\\d)\\1{12}")) return false;
    try {
        int soma = 0;
        for (int i = 0; i < 12; i++) {
            int digito = isbn.charAt(i) - '0';
            if (i % 2 == 0) {
                soma += digito * 1;
            } else {
                soma += digito * 3;
            }
        }
        int resto = soma % 10;
        int digitoVerificador = (resto == 0) ? 0 : 10 - resto;
        return digitoVerificador == (isbn.charAt(12) - '0');
    } catch (Exception e) {
        return false;
    }
}
}
