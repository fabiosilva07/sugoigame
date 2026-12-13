<?php
include "../../Includes/conectdb.php";
if ($_SERVER['REQUEST_METHOD'] != 'GET' || !isset($_GET['code'])) {
    header("Location: ../../?ses=home&msg=" . urlencode('Requisão inválida!') . "&");
    exit;
}

$appId          = '';
$appSecret      = '';

// URL informada no campo "Site URL"
$redirectUri    = urlencode('https://sugoigame.com.br/Scripts/Geral/login_facebook.php');

$code           = $_GET['code'];
$token_url      = "https://graph.facebook.com/oauth/access_token?client_id={$appId}&redirect_uri={$redirectUri}&client_secret={$appSecret}&code={$code}";

$response       = @file_get_contents($token_url);
if (!$response) {
    header("Location: ../../?ses=home&msg=" . urlencode('Falha ao conectar com o facebook!') . "&");
    exit;
}

$params         = json_decode($response, true);
if (!isset($params['access_token']) || !$params['access_token']) {
    header("Location: ../../?ses=home&msg=" . urlencode('Invalid access token!') . "&");
    exit;
}

$graph_url      = "https://graph.facebook.com/me?fields=name,email&access_token=" . $params['access_token'];
$user           = json_decode(file_get_contents($graph_url));

// Nesse IF verificamos se veio os dados corretamente
if (!isset($user->email) || !$user->email) {
    header("Location: ../../?ses=home&msg=" . urlencode('O Facebook não forneceu seu email!') . "&");
    exit;
}

$result = $connection->run("SELECT * FROM tb_conta WHERE email = ?", "s", [$user->email]);
if (!$result->count()) {
    $id_encrip = md5(time());
    $connection->run(
        "INSERT INTO tb_conta (nome, id_encrip, email, senha, ativacao, dobroes, fbid) VALUES (?, ?, ?, '', NULL, 600, ?)",
        "sssi", [$user->name, $id_encrip, $user->email, $user->id]
    );
    $result = $connection->run("SELECT * FROM tb_conta WHERE email = ?", "s", [$user->email]);
}
$conta = $result->fetch_array();

/* Lista de e-mails removida na versao local. */
if (!in_array($user->email, $allowed))
{
    header("Location: ../../?ses=home&msg=" . urlencode('Você não possui permissão!') . "&");
    exit;
}*/

$id     = $conta["conta_id"];
$cookie = md5(uniqid(time()));

$_SESSION["sg_c"] = $id;
$_SESSION["sg_k"] = $cookie;

setcookie("chat",   "0",        time() + 80000, '/', FALSE, TRUE);
setcookie("sg_c",   $id,        time() + 80000, '/', FALSE, TRUE);
setcookie("sg_k",   $cookie,    time() + 80000, '/', FALSE, TRUE);

// Atualiza o cookie do bd
$connection->run("UPDATE tb_conta SET cookie = ?, ativacao = NULL WHERE conta_id = ?", "si", [$cookie, $id]);

// Redireciona
if ($conta["tripulacao_id"])
    header("Location: ../../?ses=home");
else
    header("Location: ../../?ses=seltrip");