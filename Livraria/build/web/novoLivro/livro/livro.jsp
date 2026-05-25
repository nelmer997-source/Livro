<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@page contentType="text/html" pageEncoding="iso-8859-1"%>
<jsp:include page="/header.jsp"/>
<jsp:include page="/menu.jsp"/>

<div class="container-fluid">
    <h1 class="h3 mb-2 text-gray-800">Livros</h1>
    <p class="mb-4">Cadastro de Livro</p>
    
    <a class="btn btn-success mb-4" href="${pageContext.request.contextPath}/LivroNovo">
        <i class="fas fa-sticky-note"></i>
        <strong>Novo</strong>
    </a>
    
    <div class="card shadow">
        <div class="card-body">
            <table id="datatable" class="display">
                <thead>
                    <tr>
                        <th align="right">ID</th>
                        <th align="left">Livro</th>
                        <th align="left">ISBN</th>
                        <th align="right">Autor</th>
                        <th align="center">Data Publicação</th>
                        <th align="right">Valor</th>
                        <th Align="center">Excluir</th>
                        <th Align="center">Alterar</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="livro" items="${livros}"> 
                        <tr>
                            <th align="right">${livro.id_livro}</th>
                            <th align="left">${livro.nomeLivro}</th>
                            <th align="left">${livro.isbn}</th>
                            <th align="left">${livro.autor}</th>
                            <th align="center"><fmt:formatDate pattern = "dd/MM/yyyy" value = "${livro.dataPublicacao}" />
                            </th>
                            <th align="right"><fmt:formatNumber value = "${livro.valorLivro}" type = "currency"/></th>
                            <td align="center">
                                <a href="#" id="deletar" title="Excluir" onclick="deletar(${livro.id_livro})">
                                    <button>Excluir</button>
                                </a>
                            </td>
                            <th align="center">
                                <a href="${pageContext.request.contextPath}/LivroCarregar?id_livro=${livro.id_livro}">
                                    <button>Alterar</button>
                                </a>
                            </th>             
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>      
<script>
    $(document).ready(function() {
            console.log('entrei ready');
            $('#datatable').DataTable({
                "oLanguage": {
                    "sProcessing": "Processando...",
                    "sLengthMenu": "Mostrar _MENU_ registros",
                    "sZeroRecords": "Nenhum registro encontrado.",
                    "sInfo": "Mostrando de _START_ até _END_ de _TOTAL_ registros",
                    "sInfoEmpty": "Mostrando de 0 até 0 de 0 registros",
                    "sInfoFiltered": "",
                    "sInfoPostFix": "",
                    "sSearch": "Buscar:",
                    "sUrl": "",
                    "oPaginate": {
                        "sFirst": "Primeiro",
                        "sPrevious": "Anterior",
                        "sNext": "Seguinte",
                        "sLast": "Último"
                    }
                }
            });
        });
        
    function deletar(codigo){
        var id_livro = codigo;
        console.log(codigo);
        Swal.fire({
            title: 'Você tem certeza?',
            text: "Você não poderá recuperar depois!",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#3085d6',
            cancelButtonColor: '#d33',
            confirmButtonText: 'Sim, apague o livro!',
            cancelButtonText: 'Cancelar'
        }).then((result) => {
            if (result.isConfirmed) {
                $.ajax({
                    type: 'post',
                    url: '${pageContext.request.contextPath}/LivroExcluir',
                    data:{
                        id_livro: id_livro
                    },
                    success:
                        function(data){
                            if(data == 1){
                                Swal.fire({
                                    position: 'top-end',
                                    icon: 'success',
                                    title: 'Sucesso',
                                    text: 'Livro excluído com sucesso!',
                                    showConfirmButton: false,
                                    timer: 2000
                                })
                            } else {
                                Swal.fire({
                                    position: 'top-end',
                                    icon: 'error',
                                    title: 'Erro',
                                    text: 'Não foi possível excluir o livro!',
                                    showConfirmButton: false,
                                    timer: 2000
                                })
                            }
                            window.location.href = "${pageContext.request.contextPath}/LivroListar";
                        },
                    error:
                        function(data){
                            window.location.href = "${pageContext.request.contextPath}/LivroListar";
                        }
                });
            };
        });
    }
</script>
 <%@include file="/footer.jsp"%>