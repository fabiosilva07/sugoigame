<?php

function get_current_torneio_poneglyph()
{
    $duracao = "+150 minutes";

    $inicio = mktime(0, 0, 0, 3, 1, 2024);
    $end = strtotime($duracao, $inicio);
    $now = time();
    $id = 1;
    while ($end < $now) {
        $inicio = strtotime($duracao, $inicio);
        $end = strtotime($duracao, $inicio);
        $id++;
    }

    $limite_inscricao = strtotime('+20 minutes', $inicio);

    return [
        "start" => $inicio,
        "end" => $end,
        "limite_inscricao" => $limite_inscricao,
        "id" => $id,
    ];
}

function cron_atualiza_torneio_poneglyph()
{
    global $connection;

    $torneio = get_current_torneio_poneglyph();

    $result = $connection->run("SELECT * FROM tb_torneio WHERE id = ?", "i", [$torneio["id"]]);

    if (! $result->count()) {
        $connection->run("UPDATE tb_torneio SET `status` = ?", "i", [TORNEIO_STATUS_FINALIZADO]);

        $connection->run("INSERT INTO tb_torneio (id, `status`, inicio, limite_inscricao, limite_conclusao, coordenadas)
        VALUES (?,?,from_unixtime(?),from_unixtime(?),from_unixtime(?),?)",
            "iiiiis", [
                $torneio["id"],
                TORNEIO_STATUS_AGUARDANDO,
                $torneio["start"],
                $torneio["limite_inscricao"],
                $torneio["end"],
                json_encode([
                    1 => get_random_coord_navegavel(1),
                    2 => get_random_coord_navegavel(2),
                    3 => get_random_coord_navegavel(3),
                    4 => get_random_coord_navegavel(4),
                    5 => get_random_coord_navegavel(5),
                    6 => get_random_coord_navegavel(6),
                ])
            ]);
    } else {
        $torneio_db = $result->fetch_array();

        if ($torneio_db["status"] == TORNEIO_STATUS_AGUARDANDO && time() > $torneio["limite_inscricao"]) {
            inicia_torneio(array_merge($torneio_db, $torneio));
        }
    }
}
function cron_finaliza_chave_tripulacao_nao_pronta()
{
    global $connection;

    $torneio = get_current_torneio_poneglyph();

    $result = $connection->run(
        "SELECT * FROM tb_torneio_chave
        WHERE torneio_id = ?
        AND limite_inicio < CURRENT_TIMESTAMP()
        AND (em_andamento = 0 OR em_andamento is NULL)",
        "i", [$torneio["id"]]
    );

    while ($chave = $result->fetch_array()) {
        $vencedor = null;
        $perdedor = null;
        if (($chave["tripulacao_1_pronto"] && ! $chave["tripulacao_2_pronto"])
            || (! $chave["tripulacao_1_pronto"] && ! $chave["tripulacao_2_pronto"])) {
            $vencedor = $chave["tripulacao_1_id"];
            $perdedor = $chave["tripulacao_2_id"];
        } elseif (! $chave["tripulacao_1_pronto"] && $chave["tripulacao_2_pronto"]) {
            $vencedor = $chave["tripulacao_2_id"];
            $perdedor = $chave["tripulacao_1_id"];
        }

        if (! $chave["tripulacao_1_pronto"] || ! $chave["tripulacao_2_pronto"]) {
            finaliza_chave_torneio(
                ["vencedor_rep_mensal" => 0],
                TIPO_TORNEIO,
                ["id" => $vencedor],
                ["id" => $perdedor],
                [],
                []
            );
        }
    }
}
function cron_finaliza_chave_tempo_limite()
{
    global $connection;

    $torneio = get_current_torneio_poneglyph();

    $result = $connection->run(
        "SELECT * FROM tb_torneio_chave
        WHERE torneio_id = ?
        AND limite_fim < CURRENT_TIMESTAMP()
        AND (finalizada = 0 OR finalizada is NULL)",
        "i", [$torneio["id"]]
    );

    while ($chave = $result->fetch_array()) {
        if ($chave["tripulacao_1_id"] || $chave["tripulacao_2_id"]) {
            $personagens_combate_1 = get_personagens_combate($chave["tripulacao_1_id"]);
            $personagens_combate_2 = get_personagens_combate($chave["tripulacao_2_id"]);

            $personagens_1_vivos = filter_personagens_vivos($personagens_combate_1);
            $personagens_2_vivos = filter_personagens_vivos($personagens_combate_2);

            $perdedor_posicao = count($personagens_1_vivos) >= count($personagens_2_vivos) ? "2" : "1";

            $connection->run(
                "UPDATE tb_combate_personagens SET hp = 0, desistencia = 1 WHERE id = ? AND hp > 0",
                "i", [$chave["tripulacao_" . $perdedor_posicao . "_id"]]
            );
        }
    }
}


// Mundo vivo: tripulacoes bot participam do torneio do Poneglyph.
// Sete bots se inscrevem em cada torneio; confrontos entre bots sao
// resolvidos pela forca da tripulacao, e contra o jogador o bot ja
// entra pronto para a batalha.
function cron_bots_torneio_poneglyph()
{
    global $connection;
    try {
        $torneio = get_current_torneio_poneglyph();
        $db = $connection->run("SELECT * FROM tb_torneio WHERE id = ?", "i", [$torneio["id"]]);
        if (! $db->count()) {
            return;
        }
        $db = $db->fetch_array();
        if ($db["status"] == TORNEIO_STATUS_AGUARDANDO) {
            $ja = $connection->run(
                "SELECT COUNT(*) AS total FROM tb_torneio_inscricao ti
                 INNER JOIN tb_usuarios u ON u.id = ti.tripulacao_id
                 WHERE ti.torneio_id = ? AND u.is_bot = 1", "i", [$torneio["id"]]
            )->fetch_array();
            if (! $ja["total"]) {
                $bots = $connection->run(
                    "SELECT id FROM tb_usuarios WHERE is_bot = 1 ORDER BY RAND() LIMIT 7"
                )->fetch_all_array();
                foreach ($bots as $bot) {
                    $connection->run(
                        "INSERT IGNORE INTO tb_torneio_inscricao (torneio_id, tripulacao_id) VALUES (?,?)",
                        "ii", [$torneio["id"], $bot["id"]]
                    );
                }
            }
        } elseif ($db["status"] == TORNEIO_STATUS_ANDAMENTO) {
            // Repara torneio em andamento sem chaves (falha antiga na criacao).
            $tem_chaves = $connection->run(
                "SELECT COUNT(*) AS total FROM tb_torneio_chave WHERE torneio_id = ?",
                "i", [$torneio["id"]]
            )->fetch_array();
            if (! $tem_chaves["total"]) {
                inicia_torneio(array_merge($db, $torneio));
            }
            $chaves = $connection->run(
                "SELECT * FROM tb_torneio_chave WHERE torneio_id = ?
                 AND (finalizada IS NULL OR finalizada = 0)", "i", [$torneio["id"]]
            )->fetch_all_array();
            foreach ($chaves as $chave) {
                $ids = [$chave["tripulacao_1_id"], $chave["tripulacao_2_id"]];
                $bots = $connection->run(
                    "SELECT id FROM tb_usuarios WHERE id IN (?,?) AND is_bot = 1", "ii", $ids
                )->fetch_all_array();
                $bot_ids = array_map(function ($b) { return $b["id"]; }, $bots);
                if (count($bot_ids) == 2) {
                    $forcas = [];
                    foreach ($ids as $id) {
                        $f = $connection->run(
                            "SELECT COALESCE(SUM(lvl),0) AS total FROM tb_personagens WHERE id = ? AND ativo = 1",
                            "i", [$id]
                        )->fetch_array();
                        $forcas[$id] = (int) $f["total"] + rand(0, 20);
                    }
                    $vencedor = $forcas[$ids[0]] >= $forcas[$ids[1]] ? $ids[0] : $ids[1];
                    $perdedor = $vencedor == $ids[0] ? $ids[1] : $ids[0];
                    finaliza_chave_torneio(
                        ["vencedor_rep_mensal" => 0], TIPO_TORNEIO,
                        ["id" => $vencedor], ["id" => $perdedor], [], []
                    );
                } elseif (count($bot_ids) == 1) {
                    $posicao = $chave["tripulacao_1_id"] == $bot_ids[0] ? "1" : "2";
                    if (! $chave["tripulacao_" . $posicao . "_pronto"]) {
                        $connection->run(
                            "UPDATE tb_torneio_chave SET tripulacao_" . $posicao . "_pronto = 1 WHERE id = ?",
                            "i", [$chave["id"]]
                        );
                    }
                }
            }
        }
    } catch (Throwable $e) {
        error_log("[mundo-vivo] torneio bots: " . $e->getMessage());
    }
}

cron_atualiza_torneio_poneglyph();
cron_bots_torneio_poneglyph();
cron_finaliza_chave_tripulacao_nao_pronta();
cron_finaliza_chave_tempo_limite();
