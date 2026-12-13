<?php
require "../../Includes/conectdb.php";

$protector->need_tripulacao();
$protector->need_campanha_novo_mundo();

$campanha = DataLoader::load("campanha_novo_mundo");
$validator = new CampanhaNovoMundo($campanha, $connection, $userDetails, $protector);
$etapa = $validator->get_current_stage();

$progresso = $validator->get_current_progress();

if ($progresso["progresso_atual"] < $progresso["progresso_total"]) {
    $protector->exit_error("Você não cumpre os requisitos para concluir essa etapa.");
}

$msg = $validator->finaliza_etapa_atual();

echo $msg;
