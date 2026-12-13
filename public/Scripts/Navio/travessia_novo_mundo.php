<?php
include "../../Includes/conectdb.php";

// Travessia Grand Line <-> Novo Mundo, como no anime:
// - Sabaody (42): revestimento do navio e mergulho, emergindo na
//   Ilha dos Homens-Peixe (49). Volta pelo mesmo caminho. Rota dos
//   piratas: a Marinha nao usa o revestimento clandestino.
// - Mariejois (43): passagem oficial sobre a Red Line, emergindo em
//   Punk Hazard (44). Volta pelo mesmo caminho. Rota exclusiva da
//   Marinha: pirata nao passa pela terra dos nobres.
// A navegacao comum nao atravessa: a Red Line e as correntes barram
// o caminho oeste, entao a travessia e um servico do estaleiro.

$protector->need_tripulacao();
$protector->must_be_in_ilha();
$protector->must_be_out_of_any_kind_of_combat();
$protector->must_be_out_of_missao_and_recrute();
$protector->need_navio();

$rotas = array(
    // ilha atual => [ilha destino, custo em berries, descricao, faccao]
    42 => array(49, 50000, "revestimento e mergulho", FACCAO_PIRATA),
    49 => array(42, 50000, "revestimento e subida", FACCAO_PIRATA),
    43 => array(44, 200000, "passagem oficial sobre a Red Line", FACCAO_MARINHA),
    44 => array(43, 200000, "passagem oficial sobre a Red Line", FACCAO_MARINHA),
);

$ilha_atual = $userDetails->ilha["ilha"];
if (! isset($rotas[$ilha_atual])) {
    $protector->exit_error("A travessia para o Novo Mundo só pode ser feita de Sabaody ou Mariejois, e a volta da Ilha dos Homens-Peixe ou Punk Hazard.");
}
list($destino, $custo, $descricao, $faccao_rota) = $rotas[$ilha_atual];

if ($userDetails->tripulacao["faccao"] != $faccao_rota) {
    if ($faccao_rota == FACCAO_MARINHA) {
        $protector->exit_error("A passagem sobre a Red Line é exclusiva da Marinha. Piratas atravessam para o Novo Mundo por Sabaody, com o navio revestido.");
    }
    $protector->exit_error("O revestimento de Sabaody é a rota dos piratas. A Marinha atravessa para o Novo Mundo pela passagem oficial de Mariejois.");
}

// Destino pela coordenada oficial da ilha; se a expansao ainda nao
// foi aplicada no banco (ilha 49 ausente), emerge em Punk Hazard.
$coord = $connection->run("SELECT x, y FROM tb_mapa WHERE ilha = ? LIMIT 1", "i", $destino)->fetch_array();
if (! $coord && $destino == 49) {
    $destino = 44;
    $coord = $connection->run("SELECT x, y FROM tb_mapa WHERE ilha = ? LIMIT 1", "i", $destino)->fetch_array();
}
if (! $coord) {
    $protector->exit_error("Destino da travessia não encontrado no mapa.");
}

if ($userDetails->tripulacao["berries"] < $custo) {
    $protector->exit_error("Você precisa de " . mascara_berries($custo) . " berries para a travessia (" . $descricao . ").");
}

$connection->run(
    "UPDATE tb_usuarios
     SET berries = berries - ?, x = ?, y = ?, mar_visivel = 0,
         navegacao_destino = null, navegacao_inicio = null, navegacao_fim = null
     WHERE id = ? AND berries >= ?",
    "iiiii",
    array($custo, $coord["x"], $coord["y"], $userDetails->tripulacao["id"], $custo)
);

echo "%home";
