<?php
include "../../Includes/conectdb.php";

if (! isset($_POST["nome"])
    or ! isset($_POST["email"]) || ! validate_email($_POST["email"])
    or ! isset($_POST["senha2"])
) {
    header("location:../../?ses=cadastro&msg=Formulário incompleto.");
    exit();
}

$nome = $_POST["nome"];
$email = $_POST["email"];
$senha = $_POST["senha2"];

if (isset($_POST["padrinho"])) {
    $padrinho = $_POST["padrinho"];
    if (! validate_alphanumeric($padrinho)) {
        header("location:../../?ses=cadastro&msg=Você informou algum caracter inválido.");
        exit();
    }
}

if (strlen($nome) < 5 || strlen($senha) < 5) {
    header("location:../../?ses=cadastro&msg=Algum valor informado nao atende os requisitos de tamanho.");
    exit();
}
$senha = password_hash($senha, PASSWORD_BCRYPT);

$result = $connection->run("SELECT email FROM tb_conta WHERE email= ?", "s", $email);

if ($result->count()) {
    header("location:../../?ses=cadastro&msg=O email informado já está cadastrado.");
    exit();
}

$id_encrip = md5(time());

$ativacao = substr(md5(time()), 8, 8);

// Docker/local: conta ja nasce ativada (sem envio de e-mail).
$result = $connection->run(
    "INSERT INTO tb_conta (nome, id_encrip, email, senha, ativacao, beta)
            VALUES ( ?, ?, ?, ?, NULL, 1)",
    "ssss", array($nome, $id_encrip, $email, $senha)
);

$u_id = $result->last_id();

if (isset($_POST["padrinho"])) {
    $result = $connection->run("SELECT * FROM tb_conta WHERE id_encrip=?", "s", $padrinho);
    if ($result->count()) {
        $padrinho_info = $result->fetch_array();

        $connection->run("INSERT INTO tb_afilhados (id, afilhado) VALUES (?, ?)", "ss", array($padrinho_info["conta_id"], $u_id));
    }
}

// Docker/local: sem e-mail de ativacao; autentica direto.
$userDetails->set_authentication($u_id);
header("location:../../?ses=home");
exit;
