<div class="panel-heading">
    Campanha do Novo Mundo.
</div>
<?php render_campanha_css(); ?>

<div class="panel-body">
    <?php $campanha = DataLoader::load("campanha_novo_mundo"); ?>
    <?php $validator = new CampanhaNovoMundo($campanha, $connection, $userDetails, $protector); ?>
    <?php $etapa = $validator->get_current_stage(); ?>
    <?php render_campanha_etapa($etapa, $validator, "novo_mundo"); ?>
</div>
