<div class="panel-heading">
    Tripulações Rivais
    <?= ajuda("Tripulações Rivais", "Tripulações controladas pela máquina que navegam, evoluem e disputam o ranking com você. Ataque uma delas para ganhar berries e reputação. Depois de um ataque, a tripulação fica protegida por 6 horas.") ?>
</div>

<div class="panel-body">
    <?php
    $bots = array();
    try {
        $bots = $connection->run(
            "SELECT u.*, p.nome AS capitao_nome, p.img AS capitao_img, p.lvl AS capitao_lvl,
                    p.fama_ameaca AS capitao_fama,
                    (SELECT count(*) FROM tb_personagens WHERE id = u.id AND ativo = 1) AS tripulantes,
                    m.ilha AS ilha_atual
             FROM tb_usuarios u
             INNER JOIN tb_personagens p ON p.cod = u.cod_personagem
             LEFT JOIN tb_mapa m ON m.x = u.x AND m.y = u.y
             WHERE u.is_bot = 1
             ORDER BY u.reputacao DESC"
        )->fetch_all_array();
    } catch (Throwable $e) {
        $bots = array();
    }
    ?>
    <?php if (! count($bots)) : ?>
        <p>Nenhuma tripulação rival encontrada. Aplique o SQL do mundo vivo para povoar o mar.</p>
    <?php endif; ?>
    <ul class="list-group">
        <?php foreach ($bots as $bot) : ?>
            <li class="list-group-item">
                <div class="row">
                    <div class="col-xs-2">
                        <img src="Imagens/Personagens/Icons/<?= sprintf("%04d", $bot["capitao_img"]) ?>(0).jpg" width="60" />
                    </div>
                    <div class="col-xs-7">
                        <h4>
                            <img src="Imagens/Bandeiras/img.php?cod=<?= $bot["bandeira"] ?>&f=<?= $bot["faccao"] ?>" />
                            <?= htmlspecialchars($bot["tripulacao"]) ?>
                            <small><?= $bot["faccao"] == 1 ? "Piratas" : "Marinha" ?></small>
                        </h4>
                        <p>
                            Capitão <?= htmlspecialchars($bot["capitao_nome"]) ?> (nível <?= $bot["capitao_lvl"] ?>)
                            · <?= $bot["tripulantes"] ?> tripulantes
                            · Reputação <?= $bot["reputacao"] ?>
                            <?php if ($bot["ilha_atual"]) : ?>
                                · em <?= nome_ilha($bot["ilha_atual"]) ?>
                            <?php endif; ?>
                        </p>
                    </div>
                    <div class="col-xs-3 text-right">
                        <?php if (($bot["bot_protecao_ate"] ?? 0) > time()) : ?>
                            <button class="btn btn-default" disabled>Protegida</button>
                        <?php else : ?>
                            <button class="btn btn-danger link_confirm"
                                data-question="Atacar a tripulação <?= htmlspecialchars($bot["tripulacao"]) ?>?"
                                href="Bots/atacar.php?alvo=<?= $bot["id"] ?>">
                                Atacar
                            </button>
                        <?php endif; ?>
                    </div>
                </div>
            </li>
        <?php endforeach; ?>
    </ul>
</div>
