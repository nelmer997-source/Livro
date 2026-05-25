<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@page contentType="text/html" pageEncoding="iso-8859-1"%>
<jsp:include page="/header.jsp"/>
<jsp:include page="/menu.jsp"/>

<div class="container-fluid">

    <h1 class="h3 mb-2 text-gray-800">Alterar Livro</h1>
    <p class="mb-4">Formulário de Alteração</p>

    <a class="btn btn-secondary mb-4"
       href="${pageContext.request.contextPath}/LivroListar">
        <i class="fas fa-undo-alt"></i>
        <strong>Voltar</strong>
    </a>

    <div class="row">

        <div class="col-lg-9">

            <div class="card shadow mb-4">

                <div class="card-body">

                    <div class="form-group">
                        <label>ID</label>

                        <input class="form-control"
                               type="text"
                               name="id_livro"
                               id="id_livro"
                               value="${livro.id_livro}"
                               readonly="readonly"/>
                    </div>

                    <div class="form-group">
                        <label>Livro</label>

                        <input class="form-control"
                               type="text"
                               name="nomeLivro"
                               id="nomeLivro"
                               value="${livro.nomeLivro}"
                               maxlength="100"/>
                    </div>

                    <div class="form-group">
                        <label>Autor</label>

                        <input class="form-control"
                               type="text"
                               name="autor"
                               id="autor"
                               value="${livro.autor}"
                               maxlength="100"/>
                    </div>

                    <div class="form-group">
                        <label>ISBN</label>

                        <input class="form-control"
                               type="text"
                               name="isbn"
                               id="isbn"
                               value="${livro.isbn}"
                               maxlength="13"/>
                    </div>

                    <div class="form-group">

                        <div class="row">

                            <div class="col-sm">

                                <label>Data Publicação</label>

                                <input class="form-control"
                                       type="date"
                                       name="dataPublicacao"
                                       id="dataPublicacao"
                                       value="${livro.dataPublicacao}"/>

                            </div>

                            <div class="col-sm">

                                <label>Valor Livro</label>

                                <input class="form-control"
                                       type="text"
                                       style="text-align:right;"
                                       name="valorLivro"
                                       id="valorLivro"
                                       value="<fmt:formatNumber value='${livro.valorLivro}' type='currency'/>"/>

                            </div>

                        </div>

                    </div>

                    <div class="form-group">

                        <button class="btn btn-primary"
                                type="button"
                                onclick="alterarDados()">Alterar Livro</button>
                    </div>

                </div>

            </div>

        </div>

    </div>

</div>

<script>

    $(document).ready(function () {

        console.log("Tela alterar livro carregada");

        $("#valorLivro").maskMoney({
            prefix: 'R$ ',
            thousands: '.',
            decimal: ',',
            precision: 2
        });

    });

    function validarCampos() {

        if ($("#nomeLivro").val() === '') {

            Swal.fire({
                icon: 'error',
                title: 'Informe o nome do livro!'
            });

            $("#nomeLivro").focus();

            return false;
        }

        if ($("#autor").val() === '') {

            Swal.fire({
                icon: 'error',
                title: 'Informe o autor!'
            });

            $("#autor").focus();

            return false;
        }

        if ($("#isbn").val() === '') {

            Swal.fire({
                icon: 'error',
                title: 'Informe o ISBN!'
            });

            $("#isbn").focus();

            return false;
        }

        if ($("#dataPublicacao").val() === '') {

            Swal.fire({
                icon: 'error',
                title: 'Informe a data!'
            });

            $("#dataPublicacao").focus();

            return false;
        }

        if ($("#valorLivro").val() === '') {

            Swal.fire({
                icon: 'error',
                title: 'Informe o valor!'
            });

            $("#valorLivro").focus();

            return false;
        }

        return true;
    }

    function alterarDados() {

        if (!validarCampos()) {
            return;
        }

        console.log("Alterando livro...");

        $.ajax({

            type: 'post',

            url: 'LivroAlterar',

            data: {

                id_livro: $('#id_livro').val(),

                nomeLivro: $('#nomeLivro').val().toUpperCase(),

                autor: $('#autor').val(),

                isbn: $('#isbn').val(),

                dataPublicacao: $('#dataPublicacao').val(),

                valorLivro: $('#valorLivro').val()

            },

            success: function (data) {

                console.log(data);

                if (data == 1) {

                    Swal.fire({
                        icon: 'success',
                        title: 'Livro alterado com sucesso!',
                        timer: 3000,
                        showConfirmButton: true
                    }).then(function () {

                        window.location.href =
                                '${pageContext.request.contextPath}/LivroListar';

                    });

                } else {

                    Swal.fire({
                        icon: 'error',
                        title: 'Não foi possível alterar!'
                    });

                }

            },

            error: function () {

                Swal.fire({
                    icon: 'error',
                    title: 'Erro de comunicação com servidor!'
                });

            }

        });

    }

</script>

<jsp:include page="/footer.jsp"/>