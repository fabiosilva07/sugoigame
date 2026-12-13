<?php
// Ajuste local: aceitar localhost com porta, 127.0.0.1 e CLI como dev.
// Original exigia HTTP_HOST exatamente "localhost", então localhost:8000
// caía no configs.prod.php inexistente. Ver AJUSTES-LOCAIS.md.
$env = getenv('SUGOI_ENV') ?: 'dev';
$host = $_SERVER['HTTP_HOST'] ?? 'localhost';
$host = preg_replace('/:\d+$/', '', $host);
if (!getenv('SUGOI_ENV') && !in_array($host, ['localhost', '127.0.0.1'], true)) {
    $env = 'prod';
}

require_once (dirname(__FILE__) . '/configs.' . $env . '.php');
require_once (dirname(__FILE__) . "/classes.php");
require_once (dirname(__FILE__) . "/combate.php");
require_once (dirname(__FILE__) . "/haki.php");
require_once (dirname(__FILE__) . "/ilhas.php");
require_once (dirname(__FILE__) . "/itens.php");
require_once (dirname(__FILE__) . "/karma.php");
require_once (dirname(__FILE__) . "/missoes.php");
require_once (dirname(__FILE__) . "/navio.php");
require_once (dirname(__FILE__) . "/obstaculos.php");
require_once (dirname(__FILE__) . "/preco_chefao.php");
require_once (dirname(__FILE__) . "/profissoes.php");
require_once (dirname(__FILE__) . "/skills.php");
require_once (dirname(__FILE__) . "/variaveis_globais.php");
require_once (dirname(__FILE__) . "/vip.php");
require_once (dirname(__FILE__) . "/sistemas_desbloqueaveis.php");
require_once (dirname(__FILE__) . "/torneio.php");
