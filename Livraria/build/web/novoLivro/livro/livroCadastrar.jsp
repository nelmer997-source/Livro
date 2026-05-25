<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@page contentType="text/html" pageEncoding="iso-8859-1"%>
<jsp:include page="/header.jsp"/>
<jsp:include page="/menu.jsp"/>

<div class="container-fluid">

    <h1 class="h3 mb-2 text-gray-800">Livro</h1>
    <p class="mb-4">Formulário de Cadastro</p>

    <a class="btn btn-secondary mb-4" href="${pageContext.request.contextPath}/LivroListar">
        <i class="fas fa-undo-alt"></i>
        <strong>Voltar</strong>
    </a>
    <div class="row">
        <!-- Campos de cadastramento -->        
        <div class="col-lg-9">
            <div class="card shadow mb-4">
                <div class="card-body">
                    <div class="form-group">
                        <label>Id</label>
                        <input class="form-control" type="text" name="id_livro" id="id_livro" 
                               value="${livro.id_livro}" readonly="readonly"/>
                    </div>
                    <div class="form-group">
                        <label>Livro</label>
                        <input class="form-control" type="text" name="nomeLivro" id="nomeLivro" 
                               value="${livro.nomeLivro}" size="100" maxlength="100"/>
                    </div>
                    <div class="form-group">
                        <label>Autor</label>
                        <input class="form-control" type="text" name="autor" id="autor" 
                               value="${livro.autor}" size="100" maxlength="100" 
                               required="true"/>
                    </div>
                    <div class="form-group">
                        <label>ISBN</label>
                        <input class="form-control" type="text" name="isbn" id="isbn" 
                               value="${livro.isbn}" size="11" maxlength="13"/>
                    </div>
                    <div class="form-group">
                        <div class="form-line row">
                            <div class="col-sm">
                                <label>Data de Publicação</label>
                                <input class="form-control" type="date" name="dataPublicacao" id="dataPublicacao" 
                                       value="${livro.dataPublicacao}"/> 
                                <!--Continuar daqui-->
                            </div>
                            <div class="col-sm">
                                <label>Valor do Salário</label>
                                <input class="form-control" type="text" style="text-align:right;" 
                                           name="valorLivro" id="valorLivro" 
                                           value="<fmt:formatNumber value='${livro.valorLivro}' type='currency'/>" />
                            </div>
                        </div>
                    </div>
                    <!-- Botão de Confirmação --> 
                    <div class="form-group">
                        <button class="btn btn-success" type="submit" id="submit" onclick="validarCampos()">
                            Salvar Documento</button>
                    </div> 
                </div>
            </div>
        </div>
    </div>
</div>
                            
<script>
    $(document).ready(function () {
        console.log("entrei na ready do documento");
        $("#valorLivro").maskMoney({
            prefix: 'R$',
            suffix: '',
            allowZero: false,
            allowNegative: true,
            allowEmpty: false,
            doubleClickSelection: true,
            selectAllOnFocus: true,
            thousands: '.',
            decimal: ",",
            precision: 2,
            affixesStay: true,
            bringCareAtEndOnFocus: true
        });
        
        console.log('Ativo evento focus campo isbn');
                $('#isbn').blur(function () {
            var cpfLimpo = $('#isbn').unmask().val();
            console.log("ISBN Limpo:");
            console.log(cpfLimpo);

            if (!validarCpfCnpj(cpfLimpo)) {
                Swal.fire({
                    position: 'center',
                    icon: 'error',
                    title: 'Verifique o ISBN!',
                    showConfirmButton: true,
                    timer: 10000
                });
            } else {
                console.log("validou digito verificador isbn");
                trocaMascara($('#isbn').val());
                console.log("verificando isbn no backend");
                // Se passou pela validação local, faz a verificação no backend
                if ($('#id_livro').val() == 0){
                    $.ajax({
                        type: 'get',
                        url: 'LivroIsbnValidador', // sua servlet ou endpoint no backend
                        data: { isbn: isbnLimpo },
                        success: function (response) {
                            console.log("resposta validacao backend:")
                            console.log(response);
                            if (response == '1') {
                                Swal.fire({
                                    position: 'center',
                                    icon: 'warning',
                                    title: 'ISBN já cadastrado!',
                                    text: 'Por favor, verifique o ISBN informado.',
                                    showConfirmButton: true,
                                    timer: 4000
                                }).then(function () {
                                    $('#nomeLivro').focus();
                                });
                            }
                        },
                        error: function () {
                            console.log("Erro ao verificar ISBN no servidor.");
                        }
                    });
                }
            }
        });
        
        $('#nomeLivro').focus();
    });

    
    function trocaMascara(isbnIsbn) {
        console.log("entrei no troca mascara");
        console.log(isbnIsbn);
        
        // Se o parâmetro for undefined (ou não passado), pega do campo
        if (typeof isbnIsbn === 'undefined') {
            isbnIsbn = "";
        }

        isbnIsbn = isbnIsbn.trim();

        if (isbnIsbn !== "") {
            var masks = ['999.999.999-99', '99.999.999/9999-99'];
            var isbn = isbnIsbn.replace(/\D/g, ''); // remove tudo que não for número
            var mask = (isbn.length > 11) ? masks[1] : masks[0];
            console.log("trocou: " + mask);
            $('#isbn').unmask().mask(mask);
        } else {
            console.log("limpou mascara");
            $('#isbn').unmask();
        }
    }

    function validarCampos() {
        console.log("entrei na validação de campos");
        if (document.getElementById("nomeLivro").value === '') {
            Swal.fire({
                position: 'center',
                icon: 'error',
                title: 'Verifique o nome do Livro!',
                showConfirmButton: false,
                timer: 1000
            });
            $("#nomeLivro").focus();
        } else if (document.getElementById("isbn").value === '') {
            Swal.fire({
                position: 'center',
                icon: 'error',
                title: 'Verifique o ISBN!',
                showConfirmButton: false,
                timer: 1000
            });
            $("#isbn").focus();
        } else if (document.getElementById("autor").value === '') {
            Swal.fire({
                position: 'center',
                icon: 'error',
                title: 'Verifique o autor!',
                showConfirmButton: false,
                timer: 1000
            });
            $("#autor").focus();
        } else if (document.getElementById("dataPublicacao").value === '') {
            Swal.fire({
                position: 'center',
                icon: 'error',
                title: 'Verifique a Data de Publicação!',
                showConfirmButton: false,
                timer: 1000
            });
            $("#dataPublicacao").focus();
        } else if (document.getElementById("valorLivro").value === '') {
            Swal.fire({
                position: 'center',
                icon: 'error',
                title: 'Verifique o valor do Livro!',
                showConfirmButton: false,
                timer: 1000
            });
            $("#valorLivro").focus();
        } else {
            gravarDados();
        }
    }
    
    function gravarDados() {
        console.log("Gravando dados ....");
        $.ajax({
            type: 'post',
            url: 'LivroCadastrar',
            data: {
                id_livro: $('#id_livro').val(),
                nomeLivro: $('#nomeLivro').val().toUpperCase(),
                isbn: $('#isbn').unmask().val(),
                dataPublicacao: $('#dataPublicacao').val(),
                valorLivro: $('#valorLivro').val(),
                autor: $('#autor').val()
            },
            success: function (data) {
                console.log("resposta servlet->");
                console.log(data);
                if (data == 1) {
                    Swal.fire({
                        position: 'center',
                        icon: 'success',
                        title: 'Sucesso',
                        text: 'Livro gravado com sucesso!',
                        showConfirmButton: true,
                        timer: 3000
                    }).then(function () {
                        window.location.href = 'LivroNovo';
                    });
                } else if (data == 3) {
                    Swal.fire({
                        position: 'center',
                        icon: 'error',
                        title: 'ISBN invalido!',
                        showConfirmButton: true,
                        timer: 5000
                    }).then(function () {
                        setTimeout(function () {
                            $('#nome').focus();
                        }, 50); 
                    });
                } else if (data == 4) {
                    Swal.fire({
                        position: 'center',
                        icon: 'error',
                        title: 'ISBN já cadastrado!',
                        showConfirmButton: true,
                        timer: 5000
                    }).then(function () {
                        setTimeout(function () {
                            $('#nomeLivro').focus();
                        }, 50); 
                    });
                } else if (data == 5) {
                    Swal.fire({
                        position: 'center',
                        icon: 'error',
                        title: 'Dados em branco ou não informados, verifique!',
                        showConfirmButton: true,
                        timer: 5000
                    }).then(function () {
                        setTimeout(function () {
                            $('#nomeLivro').focus();
                        }, 50); 
                    });
                } else {
                    Swal.fire({
                        position: 'center',
                        icon: 'error',
                        title: 'Não foi possível gravar o livro!',
                        showConfirmButton: true,
                        timer: 5000
                    }).then(function () {
                        setTimeout(function () {
                            $('#nomeLivro').focus();
                        }, 50); // um pequeno atraso resolve o problema
                    });
                }
            },
            error: function () {
                Swal.fire({
                    position: 'center',
                    icon: 'error',
                    title: 'Erro de comunicação',
                    text: 'Falha na comunicação com o servidor.',
                    showConfirmButton: true,
                    timer: 5000
                }).then(function () {
                    setTimeout(function () {
                        $('#nomeLivro').focus();
                    }, 50);
                });
            }
        });
    }


</script>   
<jsp:include page="/footer.jsp"/>
