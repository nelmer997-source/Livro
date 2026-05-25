<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="/header.jsp"/>
<jsp:include page="/menu.jsp"/>

<div class="container-fluid">

    <h1>Livros</h1>

    <a class="btn btn-success mb-4"
       href="${pageContext.request.contextPath}/LivroNovo">
        Novo Livro
    </a>

    <table id="datatable" class="display">
        <thead>
            <tr>
                <th>ID</th>
                <th>Nome</th>
                <th>ISBN</th>
                <th>Autor</th>
                <th>Data</th>
                <th>Valor</th>
                <th>Excluir</th>
                <th>Alterar</th>
            </tr>
        </thead>

        <tbody>
            <c:forEach var="livro" items="${livros}">
                <tr>
                    <td>${livro.id_livro}</td>
                    <td>${livro.nomeLivro}</td>
                    <td>${livro.isbn}</td>
                    <td>${livro.autor}</td>

                    <td>
                        <fmt:formatDate value="${livro.dataPublicacao}" pattern="dd/MM/yyyy"/>
                    </td>

                    <td>
                        <fmt:formatNumber value="${livro.valorLivro}" type="currency"/>
                    </td>

                    <td>
                        <button onclick="deletar(${livro.id_livro})">
                            Excluir
                        </button>
                    </td>

                    <td>
                        <a href="${pageContext.request.contextPath}/LivroCarregar?id_livro=${livro.id_livro}">
                            <button>Alterar</button>
                        </a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

<script>
$(document).ready(function() {
    $('#datatable').DataTable();
});

function deletar(id){

    if(confirm("Deseja excluir?")){

        $.post(
            '${pageContext.request.contextPath}/LivroExcluir',
            { id: id },
            function(response){

                if(response == 1){
                    alert("Excluído com sucesso");
                }else{
                    alert("Erro ao excluir");
                }

                location.reload();
            }
        );
    }
}
</script>

<jsp:include page="/footer.jsp"/>