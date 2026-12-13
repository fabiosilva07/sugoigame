<div class="panel-heading">
    Estaleiro
    <?= ajuda("Estaleiro", "O estaleiro vende e concerta embarcações, além de vender partes importantes para aprimorar seu navio.") ?>
</div>

<div class="panel-body">
    <script type="text/javascript">
        $(function () {
            $(".bt_comprar_barco").click(function (e) {
                e.preventDefault();
                var locale = $(this).attr("href");
                bootbox.confirm({
                    title: 'Tem certeza que deseja comprar uma nova embarcação?',
                    message: "Ao comprar uma nova embarcação sua embarcação atual é trocada pela nova perdendo todos os itens equipados com ela",
                    buttons: {
                        confirm: {
                            label: 'Sim',
                            className: 'btn-success'
                        },
                        cancel: {
                            label: 'Não',
                            className: 'btn-danger'
                        }
                    },
                    callback: function (result) {
                        if (result) {
                            sendGet(locale);
                        }
                    }
                });
            });
            timeOuts["atualizaTempoReparo"] = setTimeout("atualizaTempoReparo()", 1000);

            $(".comprar_material").click(function () {
                var url = "Mercado/marcenaria_comprar.php?item=1&tipo=13";
                url += "&quant=" + $("#" + $(this).attr("id") + "_quant").val();
                sendGet(url);
            });
        });
        var cont = 0;

        function atualizaTempoReparo() {
            if (document.getElementById("tempo_reparo") != null) {
                timeOuts["atualizaTempoReparo"] = setTimeout("atualizaTempoReparo()", 1000);
                var input = document.getElementById("tempo_reparo").innerHTML - cont;
                document.getElementById("tempo_reparo_min").innerHTML = transforma_tempo(input);
                cont += 1;
                if (input < 0) {
                    loadPagina(pagina_atual);
                }
            }
        }

    </script>

    <?php if ($userDetails->navio) : ?>
        <div style="margin-bottom: 10px;">
            <?php render_navio_icon(); ?>
        </div>

        <div>
            <?php render_navio_hp_bar() ?>
        </div>
        <br />
        <br />
    <?php endif; ?>

    <?php $mods = $connection->run("SELECT * FROM tb_ilha_mod WHERE ilha = ?", "i", $userDetails->ilha["ilha"])->fetch_array(); ?>

    <?php $items = get_many_results_joined_mapped_by_type("tb_ilha_itens", "cod_item", "tipo_item", array(
        array("nome" => "tb_navio", "coluna" => "cod_navio", "tipo" => 11),
        array("nome" => "tb_item_navio_casco", "coluna" => "cod_casco", "tipo" => 3),
        array("nome" => "tb_item_navio_leme", "coluna" => "cod_leme", "tipo" => 4),
        array("nome" => "tb_item_navio_velas", "coluna" => "cod_velas", "tipo" => 5),
        array("nome" => "tb_item_navio_canhao", "coluna" => "cod_canhao", "tipo" => 12),
    ), "WHERE ilha = ?", "i", $userDetails->ilha["ilha"]); ?>

    <div class="row">
        <?php
        $meuNavio = $userDetails->navio
            ? $connection->run("SELECT * FROM tb_navio WHERE cod_navio = ? LIMIT 1", 'i', $userDetails->navio['cod_navio'])->fetch_array()
            : array("limite" => 1);

        $temCanhao = FALSE;
        $checkCanhao = $connection->run("SELECT id FROM tb_usuario_itens WHERE tipo_item = 12 AND id = ? LIMIT 1", 'i', [
            $userDetails->tripulacao['id']
        ])->count();
        if ($checkCanhao > 0) {
            $temCanhao = TRUE;
        }
        ?>
        <?php foreach ($items as $item) : ?>
            <div class="col-md-4">
                <?php $preco = $item["preco"] * $mods["mod"]; ?>
                <div class="list-group-item">
                    <?= info_item_with_img($item, $item, FALSE, FALSE, FALSE) ?>
                    <div>
                        <img src="Imagens/Icones/Berries.png" />
                        <?= mascara_berries($preco) ?>
                    </div>
                    <p>
                    <div class="form-inline">
                        <?php if ($userDetails->tripulacao["berries"] >= $preco) : ?>
                            <?php if (in_array($item["tipo_item"], [11]) && $item["limite"] > $meuNavio['limite']) : ?>
                                <button
                                    href='Mercado/marcenaria_comprar.php?item=<?= $item["cod_item"]; ?>&tipo=<?= $item["tipo_item"]; ?>'
                                    class="bt_comprar_barco btn btn-success">
                                    Comprar
                                </button>
                            <?php elseif ($item["tipo_item"] != 11) : ?>
                                <?php if (($item["tipo_item"] == 12 && $userDetails->navio['cod_canhao'] < 1 && ! $temCanhao) || $item["tipo_item"] != 12) : ?>
                                    <button
                                        href='link_Mercado/marcenaria_comprar.php?item=<?= $item["cod_item"]; ?>&tipo=<?= $item["tipo_item"]; ?>'
                                        class="link_send btn btn-success">
                                        Comprar
                                    </button>
                                <?php else : ?>
                                    <button class="btn btn-danger btn-disabled" disabled>
                                        Indisponível
                                    </button>
                                <?php endif; ?>
                            <?php else : ?>
                                <button class="btn btn-danger btn-disabled" disabled>
                                    Indisponível
                                </button>
                            <?php endif; ?>
                        <?php else : ?>
                            <button class="btn btn-danger btn-disabled" disabled>
                                Indisponível
                            </button>
                        <?php endif; ?>
                    </div>
                    </p>
                </div>
            </div>
        <?php endforeach; ?>
        <div class=" col-md-4">
            <div class="list-group-item">
                <p class="equipamentos_classe_0">
                    <img src="Imagens/Itens/168.png" /><br />
                    Bala de Canhão
                </p>
                <div>
                    <?php $preco = 10000 * $mods["mod"]; ?>
                    <img src="Imagens/Icones/Berries.png" />
                    <?= mascara_berries($preco) ?>
                </div>
                <?php if ($userDetails->tripulacao["berries"] >= $preco) : ?>
                    <p>
                    <div class="form-inline">
                        <div class="form-group">
                            <input type="number" min="1" max="100" class="form-control" size="5" id="13_quant"
                                value="1" /><br />
                        </div>
                        <button id="13" class="comprar_material btn btn-success">Comprar</button>
                    </div>
                    </p>
                <?php endif; ?>
            </div>
        </div>
    </div>

    <?php
    // Travessia Grand Line <-> Novo Mundo (Sabaody/Mariejois e volta).
    $travessia = null;
    $travessia_bloqueada = null;
    $eh_pirata = $userDetails->tripulacao["faccao"] == FACCAO_PIRATA;
    if (($userDetails->ilha["ilha"] == 42 || $userDetails->ilha["ilha"] == 49) && ! $eh_pirata) {
        $travessia_bloqueada = "O revestimento de Sabaody é a rota dos piratas. A Marinha atravessa para o Novo Mundo pela passagem oficial de Mariejois.";
    } elseif (($userDetails->ilha["ilha"] == 43 || $userDetails->ilha["ilha"] == 44) && $eh_pirata) {
        $travessia_bloqueada = "A passagem sobre a Red Line é exclusiva da Marinha: pirata não passa pela terra dos nobres. A sua rota para o Novo Mundo é por Sabaody, com o navio revestido.";
    } elseif ($userDetails->ilha["ilha"] == 42) {
        $travessia = array("Revestir o navio e mergulhar para o Novo Mundo",
            "O revestimento permite mergulhar até a Ilha dos Homens-Peixe, 10 mil metros abaixo de Sabaody, e emergir já no Novo Mundo.", 50000);
    } elseif ($userDetails->ilha["ilha"] == 49) {
        $travessia = array("Revestir o navio e subir para Sabaody",
            "O revestimento permite subir de volta à superfície, emergindo em Sabaody, na Grand Line.", 50000);
    } elseif ($userDetails->ilha["ilha"] == 43) {
        $travessia = array("Passagem oficial sobre a Red Line para o Novo Mundo",
            "A rota oficial dos nobres e da Marinha: o navio é içado sobre a Red Line e lançado no Novo Mundo, perto de Punk Hazard.", 200000);
    } elseif ($userDetails->ilha["ilha"] == 44) {
        $travessia = array("Passagem oficial sobre a Red Line para Mariejois",
            "A rota oficial de volta: o navio é içado sobre a Red Line e lançado na Grand Line, em Mariejois.", 200000);
    }
    ?>
    <?php if ($travessia_bloqueada) : ?>
        <div class="row">
            <div class="col-md-12">
                <div class="list-group-item">
                    <h4>Travessia para o Novo Mundo</h4>
                    <p><?= $travessia_bloqueada ?></p>
                </div>
            </div>
        </div>
    <?php elseif ($travessia) : ?>
        <div class="row">
            <div class="col-md-12">
                <div class="list-group-item">
                    <h4><?= $travessia[0] ?></h4>
                    <p><?= $travessia[1] ?></p>
                    <div>
                        <img src="Imagens/Icones/Berries.png" />
                        <?= mascara_berries($travessia[2]) ?>
                    </div>
                    <?php if ($userDetails->tripulacao["berries"] >= $travessia[2]) : ?>
                        <button href="Navio/travessia_novo_mundo.php"
                                class="link_confirm btn btn-success"
                                data-question="Deseja fazer a travessia por <?= mascara_berries($travessia[2]) ?> berries?">
                            Fazer a travessia
                        </button>
                    <?php else : ?>
                        <button class="btn btn-danger btn-disabled" disabled>
                            Berries insuficientes
                        </button>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    <?php endif; ?>
</div>
