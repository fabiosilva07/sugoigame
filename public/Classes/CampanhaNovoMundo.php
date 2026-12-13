<?php

// Campanha longa do Novo Mundo (expansao local): capitulos por ilha
// (Homens-Peixe, Dressrosa, Zou, Whole Cake, Wano, Egghead, Elbaf),
// progresso declarado no YAML (Data/campanha_novo_mundo.yaml), sem
// pares de metodos por etapa. Nao altera Impel Down/Enies Lobby.
class CampanhaNovoMundo extends Campanha
{
    public function get_current_stage_number()
    {
        return $this->userDetails->tripulacao["campanha_novo_mundo"] ?? 0;
    }

    protected function _para_proxima_etapa()
    {
        $etapa = $this->get_current_stage();
        $this->connection->run(
            "UPDATE tb_usuarios SET campanha_novo_mundo = ? WHERE id = ?",
            "ii", array($etapa["next"], $this->userDetails->tripulacao["id"])
        );
    }

    public function get_current_progress()
    {
        $etapa = $this->get_current_stage();
        $p = $etapa["progresso"] ?? array("tipo" => "fake");
        switch ($p["tipo"]) {
            case "ilha":
                return $this->_progresso_in_ilha($p["ilha"]);
            case "rdm":
                return $this->_progresso_derrotar_rdm($p["rdm_id"], $p["quant"] ?? 1);
            case "incursao":
                return $this->_progresso_incursao($p["ilha"], $p["adversario"] ?? 3);
            case "item":
                return $this->_progresso_item($p["cod_item"], $p["quant"] ?? 1);
            default:
                return $this->_progresso_fake();
        }
    }

    public function finaliza_etapa_atual()
    {
        $etapa = $this->get_current_stage();
        $p = $etapa["progresso"] ?? array();
        if (($p["tipo"] ?? "") == "item" && ! empty($p["consome"])) {
            $this->userDetails->reduz_item($p["cod_item"], TIPO_ITEM_REAGENT, $p["quant"] ?? 1);
        }
        $msg = $this->_finaliza_atual_etapa_simples();
        if (empty($etapa["next"])) {
            return "%oceano";
        }
        return $msg;
    }
}
