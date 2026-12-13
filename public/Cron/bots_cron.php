<?php
// Mundo vivo: simulacao preguicosa das tripulacoes controladas pela maquina.
// Roda no maximo 1 vez a cada 10 minutos, numa requisicao qualquer, e aplica
// o progresso proporcional ao tempo real decorrido (com teto de 7 dias).

function bots_ilhas_coords()
{
    return array(
        1 => array(428, 31), 2 => array(373, 30), 3 => array(352, 52),
        4 => array(368, 76), 5 => array(335, 48), 6 => array(331, 19),
        7 => array(309, 71), 8 => array(70, 51), 9 => array(107, 25),
        10 => array(124, 26), 11 => array(170, 31), 12 => array(149, 48),
        13 => array(130, 70), 14 => array(144, 85), 15 => array(424, 341),
        16 => array(415, 311), 17 => array(384, 294), 18 => array(353, 318),
        19 => array(336, 286), 20 => array(304, 318), 21 => array(289, 292),
        22 => array(35, 337), 23 => array(45, 296), 24 => array(81, 290),
        25 => array(104, 308), 26 => array(127, 329), 27 => array(166, 325),
        28 => array(157, 289)
    );
}

function bots_set_variavel($nome, $valor)
{
    global $connection;
    $existe = $connection->run("SELECT id FROM tb_variavel_global WHERE variavel = ? LIMIT 1", "s", array($nome))->count();
    if ($existe) {
        $connection->run("UPDATE tb_variavel_global SET valor_varchar = ? WHERE variavel = ?", "ss", array($valor, $nome));
    } else {
        $connection->run("INSERT INTO tb_variavel_global (variavel, valor_varchar) VALUES (?, ?)", "ss", array($nome, $valor));
    }
}

function bots_atualiza_rankings_e_poderes()
{
    global $connection;

    // Rankings lidos por Sessoes/ranking.php (tabelas tb_ranking_*).
    $connection->run("DELETE FROM tb_ranking_reputacao");
    $connection->run("INSERT INTO tb_ranking_reputacao (id, reputacao, nome, bandeira, faccao)
        SELECT id, reputacao, tripulacao, bandeira, faccao FROM tb_usuarios ORDER BY reputacao DESC, id ASC");
    $connection->run("DELETE FROM tb_ranking_reputacao_mensal");
    $connection->run("INSERT INTO tb_ranking_reputacao_mensal (id, reputacao, nome, bandeira, faccao)
        SELECT id, reputacao_mensal, tripulacao, bandeira, faccao FROM tb_usuarios ORDER BY reputacao_mensal DESC, id ASC");
    $connection->run("DELETE FROM tb_ranking_fa");
    $connection->run("INSERT INTO tb_ranking_fa (cod, nome, fama_ameaca, tripulacao, bandeira, faccao)
        SELECT p.cod, p.nome, p.fama_ameaca, u.tripulacao, u.bandeira, u.faccao
        FROM tb_personagens p INNER JOIN tb_usuarios u ON u.id = p.id
        WHERE p.ativo = 1 ORDER BY p.fama_ameaca DESC, p.cod ASC LIMIT 200");
    $tabelas_classe = array(1 => "tb_ranking_score_espadachim", 2 => "tb_ranking_score_lutador", 3 => "tb_ranking_score_atirador");
    foreach ($tabelas_classe as $classe => $tabela) {
        $connection->run("DELETE FROM $tabela");
        $connection->run("INSERT INTO $tabela (cod, nome, score, tripulacao, bandeira, faccao)
            SELECT p.cod, p.nome, p.classe_score, u.tripulacao, u.bandeira, u.faccao
            FROM tb_personagens p INNER JOIN tb_usuarios u ON u.id = p.id
            WHERE p.ativo = 1 AND p.classe = ? ORDER BY p.classe_score DESC, p.cod ASC LIMIT 200",
            "i", array($classe));
    }
    $connection->run("DELETE FROM tb_ranking_vitorias");
    $connection->run("INSERT INTO tb_ranking_vitorias (posicao, id, nome, vitorias, bandeira, faccao)
        SELECT @pos := @pos + 1, id, tripulacao, vitorias, bandeira, faccao
        FROM tb_usuarios, (SELECT @pos := 0) AS init ORDER BY vitorias DESC, id ASC");

    // Yonkou (piratas) e Almirantes (marinheiros) lidos pela home.
    foreach (array(1 => "YONKOUS", 0 => "ALMIRANTES") as $faccao => $variavel) {
        $top = $connection->run("SELECT id FROM tb_usuarios WHERE faccao = ? ORDER BY reputacao DESC, id ASC LIMIT 4",
            "i", array($faccao))->fetch_all_array();
        $ids = array();
        foreach ($top as $row) {
            $ids[] = $row["id"];
        }
        while (count($ids) < 4) {
            $ids[] = 0;
        }
        bots_set_variavel($variavel, implode(",", $ids));
    }
}

function bots_aplica_xp($bot_id, $xp)
{
    global $connection;
    if ($xp <= 0) {
        return;
    }
    $pers = $connection->run("SELECT * FROM tb_personagens WHERE id = ? AND ativo = 1", "i", array($bot_id))->fetch_all_array();
    $atributos = array("atk", "def", "agl", "res", "pre", "dex", "con", "vit");
    foreach ($pers as $p) {
        $lvl = (int) $p["lvl"];
        $atual = (int) $p["xp"] + $xp;
        $xp_max = (int) $p["xp_max"] > 0 ? (int) $p["xp_max"] : 500 * $lvl;
        $hp_max = (int) $p["hp_max"];
        $fama = (int) $p["fama_ameaca"];
        $score = (int) $p["classe_score"];
        $ganhos = array_fill_keys($atributos, 0);
        while ($atual >= $xp_max && $lvl < 58) {
            $atual -= $xp_max;
            $lvl++;
            $xp_max = 500 * $lvl;
            $hp_max += 100;
            $fama += 20000;
            $score += $lvl * 20;
            for ($i = 0; $i < 4; $i++) {
                $ganhos[$atributos[array_rand($atributos)]]++;
            }
        }
        $connection->run(
            "UPDATE tb_personagens SET lvl = ?, xp = ?, xp_max = ?, hp = ?, hp_max = ?, fama_ameaca = ?, classe_score = ?,
             atk = atk + ?, def = def + ?, agl = agl + ?, res = res + ?, pre = pre + ?, dex = dex + ?, con = con + ?, vit = vit + ?
             WHERE cod = ?",
            "iiiiiiiiiiiiiiii",
            array($lvl, $atual, $xp_max, $hp_max, $hp_max, $fama, $score,
                $ganhos["atk"], $ganhos["def"], $ganhos["agl"], $ganhos["res"],
                $ganhos["pre"], $ganhos["dex"], $ganhos["con"], $ganhos["vit"], $p["cod"])
        );
    }
}

function bots_recruta($bot)
{
    global $connection;
    $navio = $connection->run("SELECT n.limite FROM tb_usuario_navio un INNER JOIN tb_navio n ON n.cod_navio = un.cod_navio WHERE un.id = ?",
        "i", array($bot["id"]))->fetch_array();
    $limite = $navio ? (int) $navio["limite"] : 3;
    $quant = $connection->run("SELECT count(*) AS total FROM tb_personagens WHERE id = ? AND ativo = 1",
        "i", array($bot["id"]))->fetch_array()["total"];
    if ($quant >= $limite) {
        return;
    }
    $capitao = $connection->run("SELECT lvl FROM tb_personagens WHERE cod = ?", "i", array($bot["cod_personagem"]))->fetch_array();
    $lvl = max(1, (int) ($capitao ? $capitao["lvl"] : 5) - rand(1, 4));
    $primeiros = array("Rui", "Lia", "Caio", "Nina", "Teo", "Igor", "Mila", "Enzo", "Gabi", "Tom", "Alice", "Yuri", "Freya", "Sara", "Erik", "Diego", "Luna", "Pedro", "Rosa", "Hugo", "Clara", "Vera", "Otto", "Bia", "Luan");
    $ultimos = array("Maré", "Sal", "Vento", "Coral", "Onda", "Farol", "Porto", "Vela", "Leme", "Casco", "Brisa", "Rocha", "Areia", "Gelo", "Sol", "Rio", "Baía", "Serra");
    $nome = null;
    for ($tentativa = 0; $tentativa < 20 && ! $nome; $tentativa++) {
        $candidato = $primeiros[array_rand($primeiros)] . " " . $ultimos[array_rand($ultimos)];
        if (strlen($candidato) <= 15
            && ! $connection->run("SELECT cod FROM tb_personagens WHERE nome = ? LIMIT 1", "s", array($candidato))->count()) {
            $nome = $candidato;
        }
    }
    if (! $nome) {
        return;
    }
    $hp = 2500 + 100 * ($lvl - 1);
    $connection->run(
        "INSERT INTO tb_personagens (id, img, hp, hp_max, xp_max, fama_ameaca, lvl, nome, classe, classe_score, atk, def, agl, res, pre, dex, con, vit, pts)
         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 0)",
        "iiiiiiisiiiiiiiiii",
        array($bot["id"], rand(1, 433), $hp, $hp, 500 * $lvl, 20000 * ($lvl - 1), $lvl, $nome,
            rand(1, 3), $lvl * $lvl * 10,
            5 + $lvl * 2, 5 + $lvl, 5 + $lvl, 5 + $lvl, 5 + $lvl * 2, 5 + $lvl, 5 + $lvl, 5 + $lvl)
    );
    $cod = $connection->last_id();
    $connection->run("INSERT INTO tb_personagens_skil (cod, cod_skil, tipo, nome, descricao, icon)
        VALUES (?, 1, 1, 'Soco', 'Tenta acerta um soco no oponente.', 1)", "i", array($cod));
}

function cron_bots_mundo_vivo()
{
    global $connection;
    try {
        $coluna = $connection->run(
            "SELECT count(*) AS total FROM information_schema.COLUMNS
             WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'tb_usuarios' AND COLUMN_NAME = 'is_bot'"
        )->fetch_array()["total"];
        if (! $coluna) {
            return;
        }
        $bots = $connection->run("SELECT * FROM tb_usuarios WHERE is_bot = 1")->fetch_all_array();
        if (! count($bots)) {
            return;
        }

        $agora = time();
        $ultima = get_value_int_variavel_global("BOTS_ULTIMA_SIMULACAO");
        if ($ultima === false || $ultima === null) {
            $connection->run("INSERT INTO tb_variavel_global (variavel, valor_int) VALUES ('BOTS_ULTIMA_SIMULACAO', ?)",
                "i", array($agora));
            bots_atualiza_rankings_e_poderes();
            return;
        }
        $decorrido = $agora - (int) $ultima;
        if ($decorrido < 600) {
            return;
        }
        // Reivindica a rodada antes de simular, para requisicoes simultaneas nao duplicarem.
        $connection->run("UPDATE tb_variavel_global SET valor_int = ? WHERE variavel = 'BOTS_ULTIMA_SIMULACAO' AND valor_int = ?",
            "ii", array($agora, (int) $ultima));
        $horas = min($decorrido, 7 * 86400) / 3600;
        $coords = bots_ilhas_coords();
        $ilha_por_coord = array();
        foreach ($coords as $ilha => $xy) {
            $ilha_por_coord[$xy[0] . "_" . $xy[1]] = $ilha;
        }

        foreach ($bots as $bot) {
            $ritmo = (int) ($bot["bot_ritmo"] ?? 2);
            $mult = $ritmo == 1 ? 0.5 : ($ritmo == 3 ? 2.2 : 1.0);
            $variacao = 0.7 + mt_rand(0, 60) / 100;

            bots_aplica_xp($bot["id"], (int) round(200 * $mult * $variacao * $horas));
            $berries = (int) round(400 * $mult * $variacao * $horas);
            // Poneglyph (reputacao_mensal) e raro para jogador real: ganho
            // probabilistico, ~1 a cada 40 dias normal e ~1 a cada 20 dias viciado.
            $reputacao = mt_rand(1, 1000) <= $horas * $mult * 1 ? 1 : 0;
            $vitorias = (int) floor($horas * $mult * 0.3 * $variacao);
            $connection->run(
                "UPDATE tb_usuarios SET berries = berries + ?, reputacao = reputacao + ?,
                 reputacao_mensal = reputacao_mensal + ?, vitorias = vitorias + ?, ultimo_logon = ?
                 WHERE id = ?",
                "iiiiii", array($berries, $reputacao, $reputacao, $vitorias, $agora, $bot["id"])
            );

            if (mt_rand(1, 1000) <= $horas * $mult * 5) {
                bots_recruta($bot);
            }

            // A navegacao entre ilhas e feita pelo servidor do mapa
            // (avanca_bots), quadro a quadro, para os bots serem
            // encontrados navegando no oceano.
        }

        bots_atualiza_rankings_e_poderes();
    } catch (Throwable $e) {
        // A simulacao nunca pode quebrar uma requisicao do jogador.
        error_log("[mundo-vivo] " . $e->getMessage());
    }
}

cron_bots_mundo_vivo();
