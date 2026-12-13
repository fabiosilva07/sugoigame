<?php
require "../../Includes/conectdb.php";

// Mundo vivo: atacar uma tripulacao controlada pela maquina reusando o
// combate contra bot (tb_combate_bot), com os personagens reais dela.
$protector->need_tripulacao();
$protector->must_be_out_of_any_kind_of_combat();
$protector->must_be_out_of_missao_and_recrute();

$alvo_id = $protector->get_number_or_exit("alvo");

try {
    $alvo = $connection->run("SELECT * FROM tb_usuarios WHERE id = ? AND is_bot = 1", "i", array($alvo_id))->fetch_array();
} catch (Throwable $e) {
    $alvo = null;
}
if (! $alvo) {
    $protector->exit_error("Tripulação rival não encontrada.");
}
if (($alvo["bot_protecao_ate"] ?? 0) > time()) {
    $protector->exit_error("Essa tripulação está protegida depois do último ataque. Tente outra ou volte mais tarde.");
}

$personagens_bot = $connection->run("SELECT * FROM tb_personagens WHERE id = ? AND ativo = 1 AND hp > 0",
    "i", array($alvo_id))->fetch_all_array();
if (! count($personagens_bot)) {
    $protector->exit_error("Essa tripulação está sem tripulantes em condições de lutar.");
}

// Protecao de 6 horas contra farm no mesmo bot, valendo desde o ataque.
$connection->run("UPDATE tb_usuarios SET bot_protecao_ate = ? WHERE id = ?",
    "ii", array(time() + 6 * 3600, $alvo_id));

$result = $connection->run(
    "INSERT INTO tb_combate_bot (tripulacao_id, tripulacao_inimiga, faccao_inimiga, bandeira_inimiga, battle_back, bot_tripulacao_id)
     VALUE(?, ?, ?, ?, ?, ?)",
    "isisii", array($userDetails->tripulacao["id"], $alvo["tripulacao"], $alvo["faccao"], $alvo["bandeira"], 1, $alvo_id)
);
$id = $result->last_id();

foreach ($personagens_bot as $index => $bot) {
    $personagens_bot[$index]["tatic_d"] = "0";
    $personagens_bot[$index]["skin"] = $bot["skin_r"];
    $personagens_bot[$index]["titulo"] = "";
    $personagens_bot[$index]["pack_habilidade_id"] = 1;
}

$tabuleiro = array();
$bots = array();
sorteia_posicoes($personagens_bot, array("tatic" => 1), "tatic_d", 0, 4, $bots, $tabuleiro);

foreach ($bots as $pers) {
    $connection->run(
        "INSERT INTO tb_combate_personagens_bot
          (combate_bot_id, nome, lvl, img, skin_r, skin_c, hp, hp_max, mp, mp_max, atk, def, agl, res, pre, dex, con, vit, quadro_x, quadro_y, haki_esq, haki_cri, titulo, classe, classe_score, pack_habilidade_id) VALUE
          (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
        "isiiiiiiiiiiiiiiiiiiiisiii", array(
            $id, $pers["nome"], $pers["lvl"], $pers["img"], $pers["skin_r"], $pers["skin_c"], $pers["hp"], $pers["hp_max"],
            max(1, $pers["mp"]), $pers["mp_max"], $pers["atk"], $pers["def"], $pers["agl"], $pers["res"], $pers["pre"], $pers["dex"], $pers["con"], $pers["vit"],
            $pers["quadro_x"], $pers["quadro_y"], $pers["haki_esq"], $pers["haki_cri"], "", $pers["classe"], $pers["classe_score"], 1
        )
    );
}

insert_personagens_combate($userDetails->tripulacao["id"], $userDetails->personagens, $userDetails->vip, "tatic_a", 5, 9);

echo "%combate";
