-- seed-local.sql -- dados locais jogaveis do sugoigame (gerado por gerar-seed.py)
-- Fontes: catalogos do proprio jogo em public/Data/ (missoes, inimigos,
-- equipamentos, comidas, remedios, reagents, akumas, personagens) e ids
-- referenciados pelo seed oficial em database-oficial/ (tb_ilha_itens,
-- tb_ilha_missoes). Inventado apenas onde nao ha fonte: nomes/descricoes de
-- missoes, acessorios, partes de navio, receitas, personagens recrutaveis.
-- Idempotente. Nao apaga conta/tripulacao nem dados oficiais, exceto a
-- correcao documentada de tb_item_reagents (ids deslocados no dump oficial).
-- Pagamentos: nenhum plano VIP e semeado (tb_vip_planos fica vazia).
SET NAMES utf8mb3;
SET FOREIGN_KEY_CHECKS=0;


-- 0. Correcoes de ids deslocados do dump oficial (idempotentes)
UPDATE `tb_navio` SET `cod_navio` = `cod_navio` - 5
 WHERE `cod_navio` BETWEEN 6 AND 10
   AND NOT EXISTS (SELECT 1 FROM (SELECT `cod_navio` FROM `tb_navio` WHERE `cod_navio` < 6) t);
UPDATE `tb_titulos` SET `cod_titulo` = `cod_titulo` - 250
 WHERE `cod_titulo` BETWEEN 251 AND 350
   AND NOT EXISTS (SELECT 1 FROM (SELECT `cod_titulo` FROM `tb_titulos` WHERE `cod_titulo` < 251) t);


-- 1. tb_missoes: 176 missoes (valores de Data/missoes.yaml; faccao=3 ambas)
INSERT INTO `tb_missoes` (`cod_missao`,`respectiva`,`faccao`,`nome`,`descricao`,`descricao_2`,`descricao_3`,`recompensa_xp`,`recompensa_berries`,`requisito_lvl`,`requisito_missao`,`duracao`,`img`) VALUES
(1,NULL,3,'Missao 1: Bandido','Moradores da ilha pedem ajuda: Bandido esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Dono do bar para impor respeito.',250,1000,1,0,10,297),
(2,NULL,3,'Missao 2: Bandido e Bandido Irritado','Moradores da ilha pedem ajuda: Bandido e Bandido Irritado esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido e Bandido Irritado sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Dono do bar e Freguês irritado para impor respeito.',250,4000,1,0,10,303),
(3,NULL,3,'Missao 3: Assassino','Moradores da ilha pedem ajuda: Assassino esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante descuidado para impor respeito.',250,4000,2,0,30,308),
(4,NULL,3,'Missao 4: Assassino','Moradores da ilha pedem ajuda: Assassino esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante descuidado para impor respeito.',250,4000,2,0,30,308),
(5,NULL,3,'Missao 5: Arruaceiro Moreno e Arruaceiro Loiro','Moradores da ilha pedem ajuda: Arruaceiro Moreno e Arruaceiro Loiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Arruaceiro Moreno e Arruaceiro Loiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro Moreno e Marinheiro Assustado para impor respeito.',250,4000,2,0,30,309),
(6,NULL,3,'Missao 6: Arruaceiro Moreno e Arruaceiro Loiro','Moradores da ilha pedem ajuda: Arruaceiro Moreno e Arruaceiro Loiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Arruaceiro Moreno e Arruaceiro Loiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro Moreno e Marinheiro Assustado para impor respeito.',500,4000,3,0,60,309),
(7,NULL,3,'Missao 7: Arruaceiro Moreno e Arruaceiro Loiro','Moradores da ilha pedem ajuda: Arruaceiro Moreno e Arruaceiro Loiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Arruaceiro Moreno e Arruaceiro Loiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro Moreno e Marinheiro Assustado para impor respeito.',500,4000,3,0,60,309),
(8,NULL,3,'Missao 8: Assassino contumaz e Bandido frenético e','Moradores da ilha pedem ajuda: Assassino contumaz e Bandido frenético e Atirador prodígio esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Bandido frenético e Atirador prodígio sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Acompanhante perneta e Mula com carga para impor respeito.',500,4000,4,0,180,23),
(9,NULL,3,'Missao 9: Assassino contumaz e Bandido frenético e','Moradores da ilha pedem ajuda: Assassino contumaz e Bandido frenético e Atirador prodígio esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Bandido frenético e Atirador prodígio sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Acompanhante perneta e Mula com carga para impor respeito.',500,4000,4,0,180,23),
(10,NULL,3,'Missao 10: Assassino contumaz e Bandido frenético ','Moradores da ilha pedem ajuda: Assassino contumaz e Bandido frenético e Atirador prodígio esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Bandido frenético e Atirador prodígio sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Acompanhante perneta e Mula com carga para impor respeito.',500,4000,4,0,180,23),
(11,NULL,3,'Missao 11: Assassino contumaz e Bandido frenético ','Moradores da ilha pedem ajuda: Assassino contumaz e Bandido frenético e Atirador prodígio esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Bandido frenético e Atirador prodígio sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Acompanhante perneta e Mula com carga para impor respeito.',500,4000,4,0,180,23),
(12,NULL,3,'Missao 12: Assassino contumaz','Moradores da ilha pedem ajuda: Assassino contumaz esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido para impor respeito.',520,5000,5,0,300,302),
(13,NULL,3,'Missao 13: Assassino contumaz','Moradores da ilha pedem ajuda: Assassino contumaz esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido para impor respeito.',520,5000,5,0,300,302),
(14,NULL,3,'Missao 14: Assassino contumaz','Moradores da ilha pedem ajuda: Assassino contumaz esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido para impor respeito.',520,5000,5,0,300,302),
(15,NULL,3,'Missao 15: Assassino contumaz','Moradores da ilha pedem ajuda: Assassino contumaz esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido para impor respeito.',520,5000,5,0,300,302),
(16,NULL,3,'Missao 16: Assassino contumaz e Atirador prodígio','Moradores da ilha pedem ajuda: Assassino contumaz e Atirador prodígio esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Atirador prodígio sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Mula com carga para impor respeito.',540,6000,6,0,300,23),
(17,NULL,3,'Missao 17: Assassino contumaz e Atirador prodígio','Moradores da ilha pedem ajuda: Assassino contumaz e Atirador prodígio esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Atirador prodígio sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Mula com carga para impor respeito.',540,6000,6,0,300,23),
(18,NULL,3,'Missao 18: Assassino contumaz e Atirador prodígio','Moradores da ilha pedem ajuda: Assassino contumaz e Atirador prodígio esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Atirador prodígio sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Mula com carga para impor respeito.',540,6000,6,0,300,23),
(19,NULL,3,'Missao 19: Assassino contumaz e Atirador prodígio','Moradores da ilha pedem ajuda: Assassino contumaz e Atirador prodígio esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Atirador prodígio sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Mula com carga para impor respeito.',540,6000,6,0,300,23),
(20,NULL,3,'Missao 20: Assassino contumaz e Atirador prodígio','Moradores da ilha pedem ajuda: Assassino contumaz e Atirador prodígio esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Atirador prodígio sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Mula com carga para impor respeito.',540,6000,6,0,300,23),
(21,NULL,3,'Missao 21: Assassino contumaz e Atirador prodígio ','Moradores da ilha pedem ajuda: Assassino contumaz e Atirador prodígio e Bandido frenético esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Atirador prodígio e Bandido frenético sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Mula com carga e Acompanhante perneta para impor respeito.',560,7000,7,0,300,344),
(22,NULL,3,'Missao 22: Assassino contumaz e Atirador prodígio ','Moradores da ilha pedem ajuda: Assassino contumaz e Atirador prodígio e Bandido frenético esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Atirador prodígio e Bandido frenético sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Mula com carga e Acompanhante perneta para impor respeito.',560,7000,7,0,300,344),
(23,NULL,3,'Missao 23: Assassino contumaz e Atirador prodígio ','Moradores da ilha pedem ajuda: Assassino contumaz e Atirador prodígio e Bandido frenético esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Atirador prodígio e Bandido frenético sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Mula com carga e Acompanhante perneta para impor respeito.',560,7000,7,0,300,344),
(24,NULL,3,'Missao 24: Assassino contumaz e Atirador prodígio ','Moradores da ilha pedem ajuda: Assassino contumaz e Atirador prodígio e Bandido frenético esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Atirador prodígio e Bandido frenético sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Mula com carga e Acompanhante perneta para impor respeito.',560,7000,7,0,300,344),
(25,NULL,3,'Missao 25: Assassino contumaz e Atirador prodígio ','Moradores da ilha pedem ajuda: Assassino contumaz e Atirador prodígio e Bandido frenético esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Atirador prodígio e Bandido frenético sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Mula com carga e Acompanhante perneta para impor respeito.',560,7000,7,0,300,344),
(26,NULL,3,'Missao 26: Assassino contumaz e Espadachim violent','Moradores da ilha pedem ajuda: Assassino contumaz e Espadachim violento esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Espadachim violento sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Marinheiro de renome para impor respeito.',580,8000,8,0,300,338),
(27,NULL,3,'Missao 27: Assassino contumaz e Espadachim violent','Moradores da ilha pedem ajuda: Assassino contumaz e Espadachim violento esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Espadachim violento sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Marinheiro de renome para impor respeito.',580,8000,8,0,300,338),
(28,NULL,3,'Missao 28: Assassino contumaz e Espadachim violent','Moradores da ilha pedem ajuda: Assassino contumaz e Espadachim violento esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Espadachim violento sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Marinheiro de renome para impor respeito.',580,8000,8,0,300,338),
(29,NULL,3,'Missao 29: Assassino contumaz e Espadachim violent','Moradores da ilha pedem ajuda: Assassino contumaz e Espadachim violento esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Espadachim violento sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Marinheiro de renome para impor respeito.',580,8000,8,0,300,338),
(30,NULL,3,'Missao 30: Assassino contumaz e Espadachim violent','Moradores da ilha pedem ajuda: Assassino contumaz e Espadachim violento esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Espadachim violento sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Marinheiro de renome para impor respeito.',580,8000,8,0,300,338),
(31,NULL,3,'Missao 31: Assassino contumaz e Espadachim violent','Moradores da ilha pedem ajuda: Assassino contumaz e Espadachim violento esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Espadachim violento sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Marinheiro de renome para impor respeito.',600,9000,9,0,300,338),
(32,NULL,3,'Missao 32: Assassino contumaz e Espadachim violent','Moradores da ilha pedem ajuda: Assassino contumaz e Espadachim violento esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Espadachim violento sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Marinheiro de renome para impor respeito.',600,9000,9,0,300,338),
(33,NULL,3,'Missao 33: Assassino contumaz e Espadachim violent','Moradores da ilha pedem ajuda: Assassino contumaz e Espadachim violento esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Espadachim violento sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Marinheiro de renome para impor respeito.',600,9000,9,0,300,338),
(34,NULL,3,'Missao 34: Assassino contumaz e Espadachim violent','Moradores da ilha pedem ajuda: Assassino contumaz e Espadachim violento esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Espadachim violento sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Marinheiro de renome para impor respeito.',600,9000,9,0,300,338),
(35,NULL,3,'Missao 35: Assassino contumaz e Espadachim violent','Moradores da ilha pedem ajuda: Assassino contumaz e Espadachim violento esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Assassino contumaz e Espadachim violento sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Viajante perdido e Marinheiro de renome para impor respeito.',600,9000,9,0,300,338),
(36,NULL,3,'Missao 36: Atirador prodígio e Assassino contumaz ','Moradores da ilha pedem ajuda: Atirador prodígio e Assassino contumaz e Espadachim violento esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Atirador prodígio e Assassino contumaz e Espadachim violento sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Mula com carga e Viajante perdido e Marinheiro de renome para impor respeito.',620,10000,10,0,300,338),
(37,NULL,3,'Missao 37: Atirador prodígio e Assassino contumaz ','Moradores da ilha pedem ajuda: Atirador prodígio e Assassino contumaz e Espadachim violento esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Atirador prodígio e Assassino contumaz e Espadachim violento sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Mula com carga e Viajante perdido e Marinheiro de renome para impor respeito.',620,10000,10,0,300,338),
(38,NULL,3,'Missao 38: Atirador prodígio e Assassino contumaz ','Moradores da ilha pedem ajuda: Atirador prodígio e Assassino contumaz e Espadachim violento esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Atirador prodígio e Assassino contumaz e Espadachim violento sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Mula com carga e Viajante perdido e Marinheiro de renome para impor respeito.',620,10000,10,0,300,338),
(39,NULL,3,'Missao 39: Atirador prodígio e Assassino contumaz ','Moradores da ilha pedem ajuda: Atirador prodígio e Assassino contumaz e Espadachim violento esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Atirador prodígio e Assassino contumaz e Espadachim violento sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Mula com carga e Viajante perdido e Marinheiro de renome para impor respeito.',620,10000,10,0,300,338),
(40,NULL,3,'Missao 40: Atirador prodígio e Assassino contumaz ','Moradores da ilha pedem ajuda: Atirador prodígio e Assassino contumaz e Espadachim violento esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Atirador prodígio e Assassino contumaz e Espadachim violento sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Mula com carga e Viajante perdido e Marinheiro de renome para impor respeito.',620,10000,10,0,300,338),
(41,NULL,3,'Missao 41: Atirador prodígio e Assassino contumaz ','Moradores da ilha pedem ajuda: Atirador prodígio e Assassino contumaz e Espadachim violento esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Atirador prodígio e Assassino contumaz e Espadachim violento sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Mula com carga e Viajante perdido e Marinheiro de renome para impor respeito.',620,10000,10,0,300,338),
(42,NULL,3,'Missao 42: Viajante trapaceiro','Moradores da ilha pedem ajuda: Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro famoso para impor respeito.',640,11000,11,0,300,328),
(43,NULL,3,'Missao 43: Viajante trapaceiro','Moradores da ilha pedem ajuda: Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro famoso para impor respeito.',640,11000,11,0,300,328),
(44,NULL,3,'Missao 44: Viajante trapaceiro','Moradores da ilha pedem ajuda: Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro famoso para impor respeito.',640,11000,11,0,300,328),
(45,NULL,3,'Missao 45: Viajante trapaceiro','Moradores da ilha pedem ajuda: Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro famoso para impor respeito.',640,11000,11,0,300,328),
(46,NULL,3,'Missao 46: Viajante trapaceiro','Moradores da ilha pedem ajuda: Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro famoso para impor respeito.',640,11000,11,0,300,328),
(47,NULL,3,'Missao 47: Viajante trapaceiro','Moradores da ilha pedem ajuda: Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro famoso para impor respeito.',640,11000,11,0,300,328),
(48,NULL,3,'Missao 48: Espadachim violento e Viajante trapacei','Moradores da ilha pedem ajuda: Espadachim violento e Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim violento e Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro de renome e Marinheiro famoso para impor respeito.',660,12000,12,0,300,328),
(49,NULL,3,'Missao 49: Espadachim violento e Viajante trapacei','Moradores da ilha pedem ajuda: Espadachim violento e Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim violento e Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro de renome e Marinheiro famoso para impor respeito.',660,12000,12,0,300,328),
(50,NULL,3,'Missao 50: Espadachim violento e Viajante trapacei','Moradores da ilha pedem ajuda: Espadachim violento e Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim violento e Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro de renome e Marinheiro famoso para impor respeito.',660,12000,12,0,300,328),
(51,NULL,3,'Missao 51: Espadachim violento e Viajante trapacei','Moradores da ilha pedem ajuda: Espadachim violento e Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim violento e Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro de renome e Marinheiro famoso para impor respeito.',660,12000,12,0,300,328),
(52,NULL,3,'Missao 52: Espadachim violento e Viajante trapacei','Moradores da ilha pedem ajuda: Espadachim violento e Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim violento e Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro de renome e Marinheiro famoso para impor respeito.',660,12000,12,0,300,328),
(53,NULL,3,'Missao 53: Espadachim violento e Viajante trapacei','Moradores da ilha pedem ajuda: Espadachim violento e Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim violento e Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro de renome e Marinheiro famoso para impor respeito.',660,12000,12,0,300,328),
(54,NULL,3,'Missao 54: Espadachim violento e Viajante trapacei','Moradores da ilha pedem ajuda: Espadachim violento e Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim violento e Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro de renome e Marinheiro famoso para impor respeito.',680,13000,13,0,300,328),
(55,NULL,3,'Missao 55: Espadachim violento e Viajante trapacei','Moradores da ilha pedem ajuda: Espadachim violento e Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim violento e Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro de renome e Marinheiro famoso para impor respeito.',680,13000,13,0,300,328),
(56,NULL,3,'Missao 56: Espadachim violento e Viajante trapacei','Moradores da ilha pedem ajuda: Espadachim violento e Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim violento e Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro de renome e Marinheiro famoso para impor respeito.',680,13000,13,0,300,328),
(57,NULL,3,'Missao 57: Espadachim violento e Viajante trapacei','Moradores da ilha pedem ajuda: Espadachim violento e Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim violento e Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro de renome e Marinheiro famoso para impor respeito.',680,13000,13,0,300,328),
(58,NULL,3,'Missao 58: Espadachim violento e Viajante trapacei','Moradores da ilha pedem ajuda: Espadachim violento e Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim violento e Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro de renome e Marinheiro famoso para impor respeito.',680,13000,13,0,300,328),
(59,NULL,3,'Missao 59: Espadachim violento e Viajante trapacei','Moradores da ilha pedem ajuda: Espadachim violento e Viajante trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim violento e Viajante trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro de renome e Marinheiro famoso para impor respeito.',680,13000,13,0,300,328),
(60,NULL,3,'Missao 60: Bandido procurado','Moradores da ilha pedem ajuda: Bandido procurado esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido procurado sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Tenente da marinha para impor respeito.',680,14000,14,0,300,296),
(61,NULL,3,'Missao 61: Bandido procurado','Moradores da ilha pedem ajuda: Bandido procurado esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido procurado sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Tenente da marinha para impor respeito.',680,14000,14,0,300,296),
(62,NULL,3,'Missao 62: Bandido procurado','Moradores da ilha pedem ajuda: Bandido procurado esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido procurado sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Tenente da marinha para impor respeito.',680,14000,14,0,300,296),
(63,NULL,3,'Missao 63: Bandido procurado','Moradores da ilha pedem ajuda: Bandido procurado esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido procurado sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Tenente da marinha para impor respeito.',680,14000,14,0,300,296),
(64,NULL,3,'Missao 64: Bandido procurado','Moradores da ilha pedem ajuda: Bandido procurado esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido procurado sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Tenente da marinha para impor respeito.',680,14000,14,0,300,296),
(65,NULL,3,'Missao 65: Bandido procurado','Moradores da ilha pedem ajuda: Bandido procurado esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido procurado sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Tenente da marinha para impor respeito.',680,14000,14,0,300,296),
(66,NULL,3,'Missao 66: Bandido traiçoeiro e Bandido procurado','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Bandido procurado esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Bandido procurado sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Capitão da marinha e Tenente da marinha para impor respeito.',700,15000,15,0,300,296),
(67,NULL,3,'Missao 67: Bandido traiçoeiro e Bandido procurado','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Bandido procurado esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Bandido procurado sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Capitão da marinha e Tenente da marinha para impor respeito.',700,15000,15,0,300,296),
(68,NULL,3,'Missao 68: Bandido traiçoeiro e Bandido procurado','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Bandido procurado esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Bandido procurado sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Capitão da marinha e Tenente da marinha para impor respeito.',700,15000,15,0,300,296),
(69,NULL,3,'Missao 69: Bandido traiçoeiro e Bandido procurado','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Bandido procurado esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Bandido procurado sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Capitão da marinha e Tenente da marinha para impor respeito.',700,15000,15,0,300,296),
(70,NULL,3,'Missao 70: Bandido traiçoeiro e Bandido procurado','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Bandido procurado esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Bandido procurado sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Capitão da marinha e Tenente da marinha para impor respeito.',700,15000,15,0,300,296),
(71,NULL,3,'Missao 71: Bandido traiçoeiro e Bandido procurado','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Bandido procurado esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Bandido procurado sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Capitão da marinha e Tenente da marinha para impor respeito.',700,15000,15,0,300,296),
(72,NULL,3,'Missao 72: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,16000,16,0,300,344),
(73,NULL,3,'Missao 73: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,16000,16,0,300,344),
(74,NULL,3,'Missao 74: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,16000,16,0,300,344),
(75,NULL,3,'Missao 75: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,17000,17,0,300,344),
(76,NULL,3,'Missao 76: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,17000,17,0,300,344),
(77,NULL,3,'Missao 77: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,17000,17,0,300,344),
(78,NULL,3,'Missao 78: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,18000,18,0,300,344),
(79,NULL,3,'Missao 79: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,18000,18,0,300,344),
(80,NULL,3,'Missao 80: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,18000,18,0,300,344),
(81,NULL,3,'Missao 81: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,19000,19,0,300,344),
(82,NULL,3,'Missao 82: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,19000,19,0,300,344),
(83,NULL,3,'Missao 83: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,19000,19,0,300,344),
(84,NULL,3,'Missao 84: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,20000,20,0,300,344),
(85,NULL,3,'Missao 85: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,20000,20,0,300,344),
(86,NULL,3,'Missao 86: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,20000,20,0,300,344),
(87,NULL,3,'Missao 87: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,21000,21,0,300,344),
(88,NULL,3,'Missao 88: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,21000,21,0,300,344),
(89,NULL,3,'Missao 89: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,21000,21,0,300,344),
(90,NULL,3,'Missao 90: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,22000,22,0,300,344),
(91,NULL,3,'Missao 91: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,22000,22,0,300,344),
(92,NULL,3,'Missao 92: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,22000,22,0,300,344),
(93,NULL,3,'Missao 93: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,23000,23,0,300,344),
(94,NULL,3,'Missao 94: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,23000,23,0,300,344),
(95,NULL,3,'Missao 95: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,23000,23,0,300,344),
(96,NULL,3,'Missao 96: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,24000,24,0,300,344),
(97,NULL,3,'Missao 97: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,24000,24,0,300,344),
(98,NULL,3,'Missao 98: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,24000,24,0,300,344),
(99,NULL,3,'Missao 99: Ladrão sorrateiro e Bandido traiçoeiro ','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,25000,25,0,300,344),
(100,NULL,3,'Missao 100: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,25000,25,0,300,344),
(101,NULL,3,'Missao 101: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,25000,25,0,300,344),
(102,NULL,3,'Missao 102: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,26000,26,0,300,3),
(103,NULL,3,'Missao 103: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,26000,26,0,300,3),
(104,NULL,3,'Missao 104: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,26000,26,0,300,3),
(105,NULL,3,'Missao 105: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,27000,27,0,300,3),
(106,NULL,3,'Missao 106: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,27000,27,0,300,3),
(107,NULL,3,'Missao 107: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,27000,27,0,300,3),
(108,NULL,3,'Missao 108: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,28000,28,0,300,3),
(109,NULL,3,'Missao 109: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,28000,28,0,300,3),
(110,NULL,3,'Missao 110: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,28000,28,0,300,3),
(111,NULL,3,'Missao 111: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,29000,29,0,300,3),
(112,NULL,3,'Missao 112: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,29000,29,0,300,3),
(113,NULL,3,'Missao 113: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,29000,29,0,300,3),
(114,NULL,3,'Missao 114: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,30000,30,0,300,3),
(115,NULL,3,'Missao 115: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,30000,30,0,300,3),
(116,NULL,3,'Missao 116: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,30000,30,0,300,3),
(117,NULL,3,'Missao 117: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,31000,31,0,300,3),
(118,NULL,3,'Missao 118: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,31000,31,0,300,3),
(119,NULL,3,'Missao 119: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,31000,31,0,300,3),
(120,NULL,3,'Missao 120: Bandido traiçoeiro e Pirata trapaceiro','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,32000,32,0,300,3),
(121,NULL,3,'Missao 121: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,32000,32,0,300,3),
(122,NULL,3,'Missao 122: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,32000,32,0,300,3),
(123,NULL,3,'Missao 123: Bandido traiçoeiro e Pirata trapaceiro','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,33000,33,0,300,3),
(124,NULL,3,'Missao 124: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,33000,33,0,300,3),
(125,NULL,3,'Missao 125: Ladrão sorrateiro e Bandido traiçoeiro','Moradores da ilha pedem ajuda: Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Ladrão sorrateiro e Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,33000,33,0,300,3),
(126,NULL,3,'Missao 126: Bandido traiçoeiro e Pirata trapaceiro','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,34000,34,0,300,186),
(127,NULL,3,'Missao 127: Bandido traiçoeiro e Pirata trapaceiro','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,34000,34,0,300,186),
(128,NULL,3,'Missao 128: Bandido traiçoeiro e Pirata trapaceiro','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,34000,34,0,300,186),
(129,NULL,3,'Missao 129: Bandido traiçoeiro e Pirata trapaceiro','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,35000,35,0,300,186),
(130,NULL,3,'Missao 130: Bandido traiçoeiro e Pirata trapaceiro','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,35000,35,0,300,186),
(131,NULL,3,'Missao 131: Bandido traiçoeiro e Pirata trapaceiro','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,35000,35,0,300,186),
(132,NULL,3,'Missao 132: Pirata trapaceiro e Espadachim Poderos','Moradores da ilha pedem ajuda: Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,36000,36,0,300,186),
(133,NULL,3,'Missao 133: Bandido traiçoeiro e Pirata trapaceiro','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,36000,36,0,300,186),
(134,NULL,3,'Missao 134: Bandido traiçoeiro e Pirata trapaceiro','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,36000,36,0,300,186),
(135,NULL,3,'Missao 135: Bandido traiçoeiro e Pirata trapaceiro','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,37000,37,0,300,186),
(136,NULL,3,'Missao 136: Bandido traiçoeiro e Pirata trapaceiro','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,37000,37,0,300,186),
(137,NULL,3,'Missao 137: Bandido traiçoeiro e Pirata trapaceiro','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,37000,37,0,300,186),
(138,NULL,3,'Missao 138: Pirata trapaceiro e Espadachim Poderos','Moradores da ilha pedem ajuda: Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,38000,38,0,300,186),
(139,NULL,3,'Missao 139: Pirata trapaceiro e Espadachim Poderos','Moradores da ilha pedem ajuda: Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,38000,38,0,300,186),
(140,NULL,3,'Missao 140: Bandido traiçoeiro e Pirata trapaceiro','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,38000,38,0,300,186),
(141,NULL,3,'Missao 141: Pirata trapaceiro e Espadachim Poderos','Moradores da ilha pedem ajuda: Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,39000,39,0,300,186),
(142,NULL,3,'Missao 142: Bandido traiçoeiro e Pirata trapaceiro','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,39000,39,0,300,186),
(143,NULL,3,'Missao 143: Bandido traiçoeiro e Pirata trapaceiro','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,39000,39,0,300,186),
(144,NULL,3,'Missao 144: Espadachim Poderoso e Lutador Infame e','Moradores da ilha pedem ajuda: Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,40000,40,0,300,11),
(145,NULL,3,'Missao 145: Pirata trapaceiro e Espadachim Poderos','Moradores da ilha pedem ajuda: Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,40000,40,0,300,11),
(146,NULL,3,'Missao 146: Pirata trapaceiro e Espadachim Poderos','Moradores da ilha pedem ajuda: Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,40000,40,0,300,11),
(147,NULL,3,'Missao 147: Pirata trapaceiro e Espadachim Poderos','Moradores da ilha pedem ajuda: Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,41000,41,0,300,11),
(148,NULL,3,'Missao 148: Pirata trapaceiro e Espadachim Poderos','Moradores da ilha pedem ajuda: Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,41000,41,0,300,11),
(149,NULL,3,'Missao 149: Bandido traiçoeiro e Pirata trapaceiro','Moradores da ilha pedem ajuda: Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Bandido traiçoeiro e Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,41000,41,0,300,11),
(150,NULL,3,'Missao 150: Espadachim Poderoso e Lutador Infame e','Moradores da ilha pedem ajuda: Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,42000,42,0,300,11),
(151,NULL,3,'Missao 151: Espadachim Poderoso e Lutador Infame e','Moradores da ilha pedem ajuda: Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,42000,42,0,300,11),
(152,NULL,3,'Missao 152: Pirata trapaceiro e Espadachim Poderos','Moradores da ilha pedem ajuda: Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,42000,42,0,300,11),
(153,NULL,3,'Missao 153: Espadachim Poderoso e Lutador Infame e','Moradores da ilha pedem ajuda: Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,43000,43,0,300,11),
(154,NULL,3,'Missao 154: Pirata trapaceiro e Espadachim Poderos','Moradores da ilha pedem ajuda: Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,43000,43,0,300,11),
(155,NULL,3,'Missao 155: Pirata trapaceiro e Espadachim Poderos','Moradores da ilha pedem ajuda: Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,43000,43,0,300,11),
(156,NULL,3,'Missao 156: Espadachim Poderoso e Lutador Infame e','Moradores da ilha pedem ajuda: Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,44000,44,0,300,11),
(157,NULL,3,'Missao 157: Espadachim Poderoso e Lutador Infame e','Moradores da ilha pedem ajuda: Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,44000,44,0,300,11),
(158,NULL,3,'Missao 158: Espadachim Poderoso e Lutador Infame e','Moradores da ilha pedem ajuda: Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,44000,44,0,300,11),
(159,NULL,3,'Missao 159: Espadachim Poderoso e Lutador Infame e','Moradores da ilha pedem ajuda: Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,45000,45,0,300,11),
(160,NULL,3,'Missao 160: Espadachim Poderoso e Lutador Infame e','Moradores da ilha pedem ajuda: Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,45000,45,0,300,11),
(161,NULL,3,'Missao 161: Pirata trapaceiro e Espadachim Poderos','Moradores da ilha pedem ajuda: Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Pirata trapaceiro e Espadachim Poderoso e Lutador Infame e Atirador Preciso sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Marinheiro para impor respeito.',700,45000,45,0,300,11),
(162,NULL,3,'Missao 162: Espadachim do Novo Mundo e Lutador do ','Moradores da ilha pedem ajuda: Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo para impor respeito.',700,46000,46,0,300,104),
(163,NULL,3,'Missao 163: Espadachim do Novo Mundo e Lutador do ','Moradores da ilha pedem ajuda: Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo para impor respeito.',700,46000,46,0,300,104),
(164,NULL,3,'Missao 164: Espadachim do Novo Mundo e Lutador do ','Moradores da ilha pedem ajuda: Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo para impor respeito.',700,46000,46,0,300,104),
(165,NULL,3,'Missao 165: Espadachim do Novo Mundo e Lutador do ','Moradores da ilha pedem ajuda: Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo para impor respeito.',700,47000,47,0,300,104),
(166,NULL,3,'Missao 166: Espadachim do Novo Mundo e Lutador do ','Moradores da ilha pedem ajuda: Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo para impor respeito.',700,47000,47,0,300,104),
(167,NULL,3,'Missao 167: Espadachim do Novo Mundo e Lutador do ','Moradores da ilha pedem ajuda: Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo para impor respeito.',700,47000,47,0,300,104),
(168,NULL,3,'Missao 168: Espadachim do Novo Mundo e Lutador do ','Moradores da ilha pedem ajuda: Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo para impor respeito.',700,48000,48,0,300,104),
(169,NULL,3,'Missao 169: Espadachim do Novo Mundo e Lutador do ','Moradores da ilha pedem ajuda: Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo para impor respeito.',700,48000,48,0,300,104),
(170,NULL,3,'Missao 170: Espadachim do Novo Mundo e Lutador do ','Moradores da ilha pedem ajuda: Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo para impor respeito.',700,48000,48,0,300,104),
(171,NULL,3,'Missao 171: Espadachim do Novo Mundo e Lutador do ','Moradores da ilha pedem ajuda: Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo para impor respeito.',700,49000,49,0,300,104),
(172,NULL,3,'Missao 172: Espadachim do Novo Mundo e Lutador do ','Moradores da ilha pedem ajuda: Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo para impor respeito.',700,49000,49,0,300,104),
(173,NULL,3,'Missao 173: Espadachim do Novo Mundo e Lutador do ','Moradores da ilha pedem ajuda: Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo para impor respeito.',700,49000,49,0,300,104),
(174,NULL,3,'Missao 174: Espadachim do Novo Mundo e Lutador do ','Moradores da ilha pedem ajuda: Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo para impor respeito.',700,50000,50,0,600,104),
(175,NULL,3,'Missao 175: Espadachim do Novo Mundo e Lutador do ','Moradores da ilha pedem ajuda: Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo para impor respeito.',700,50000,50,0,600,104),
(176,NULL,3,'Missao 176: Espadachim do Novo Mundo e Lutador do ','Moradores da ilha pedem ajuda: Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo esta causando problemas por aqui. Enfrente o problema e traga paz de volta para a ilha.','De boa fe: proteja os moradores e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo sem machucar inocentes.','De ma fe: tome o que quiser a forca e derrote Espadachim do Novo Mundo e Lutador do Novo Mundo e Atirador do Novo Mundo para impor respeito.',700,50000,50,0,600,104)
ON DUPLICATE KEY UPDATE `respectiva`=VALUES(`respectiva`), `faccao`=VALUES(`faccao`), `nome`=VALUES(`nome`), `descricao`=VALUES(`descricao`), `descricao_2`=VALUES(`descricao_2`), `descricao_3`=VALUES(`descricao_3`), `recompensa_xp`=VALUES(`recompensa_xp`), `recompensa_berries`=VALUES(`recompensa_berries`), `requisito_lvl`=VALUES(`requisito_lvl`), `requisito_missao`=VALUES(`requisito_missao`), `duracao`=VALUES(`duracao`), `img`=VALUES(`img`);

-- 2. tb_equipamentos: 536 equipamentos (Data/equipamentos.json)
INSERT INTO `tb_equipamentos` (`item`,`img`,`cat_dano`,`b_1`,`b_2`,`categoria`,`nome`,`descricao`,`lvl`,`treino_max`,`slot`,`requisito`) VALUES
(1,59,2,1,1,6,'Kokutou Yoru','"Espada da Noite Negra", única espada de gume comprimento com uma ligeira curva no final da lâmina. Globalmente, a Kokuto Yoru se parece com uma grande cruz negra.',50,70,10,1),
(2,169,1,1,1,6,'Shodai Kitetsu','Kitetsu é um ferreiro que criou a série espada Kitetsu.<br/>\r\nAssim como todas as espadas feitas por Kitetsu, esta é mais uma dita ser amaldiçoada, e supostamente irá trazer uma morte horrível para todos os seus proprietários.',50,70,9,1),
(3,169,1,1,1,6,'Osafune Hidemitsu','Espada forjada pelo melhor ferreiro como presente a um grande guerreiro que defendeu seu reino por mais de 50 gerações.',50,70,9,1),
(4,56,1,1,1,1,'Espada sem nome','Uma simples espada feita de ferro',1,10,9,0),
(5,146,3,1,2,1,'Chapéu amarelo','Um simples chapéu feito de couro',1,10,1,0),
(6,69,3,2,3,1,'Camisa de algodão','Uma simples camisa feita de algodão',1,10,2,0),
(7,171,3,3,4,1,'Calça de algodão','Uma simples Calça feita de algodão',1,10,3,0),
(8,132,3,4,5,1,'Botas de couro','Um simples par de botas feitas de couro',1,10,4,0),
(9,71,3,5,6,1,'Luva de algodão','Uma única luva feita de algodão',1,10,5,0),
(10,57,3,2,2,1,'Escudo sem nome','Um simples escudo feito de madeira',1,10,8,0),
(11,139,3,1,2,1,'Toppa','Cartola de baixa qualidade',2,10,1,0),
(12,86,3,2,3,1,'Camisa de linho','Camisa de baixa qualidade',3,10,2,0),
(13,172,3,3,4,1,'Pantsu tei hinshitsu','Calça de baixa qualidade',4,10,3,0),
(14,76,3,4,5,1,'Tei hinshitsu no butsu','Botas de baixa qualidade',5,10,4,0),
(15,72,3,5,6,1,'Tei hinshitsu no tebukuro','Luvas de baixa qualidade',6,10,5,0),
(16,173,3,6,7,1,'Mofu','Cobertor que pode ser usado com capa',7,10,6,0),
(17,164,1,1,1,1,'Tei hinshitsu no ken','Espada de baixa qualidade',8,10,9,1),
(18,30,2,1,3,1,'Ono','Machado de madeira',8,10,10,2),
(19,41,1,1,6,1,'Pisutoru','Pistola comum',8,10,7,3),
(20,3,3,2,2,1,'Shirudo','Um escudo comum',8,10,8,0),
(21,81,3,1,2,1,'Megane','Óculos com lentes bi-focais 1.9 graus',9,10,1,0),
(22,84,3,2,3,1,'Aka shatsu','Camisa vermelha sem mangas, ótima para dias quentes',10,10,2,0),
(23,174,3,3,4,1,'Chairo no zubon','Calça leve e bem resistente',11,10,3,0),
(24,77,3,4,5,1,'Kuroi butsu','Botas de couro na cor preta',12,10,4,0),
(25,73,3,5,6,1,'Shiroi tebukuro','Um par de luvas brancas',13,10,5,0),
(26,153,3,6,7,1,'Aoi kaba','Sobretudo azul com detalhes dourados nas mangas e nos ombros.',14,10,6,0),
(27,40,1,1,1,1,'Katana','Katana sem nome',15,10,9,1),
(28,31,2,1,3,1,'Ono kyoka','Machado feito de aço e um tipo incomun de madeira',15,10,10,2),
(29,41,2,1,5,1,'Sandan ju','Espingarda comum',15,10,10,3),
(30,16,3,2,2,1,'Midoriiro no uroko','Um escudo comum pintado de verde',15,10,8,0),
(31,140,3,1,2,1,'Kakurega','Toca rosa',16,10,1,0),
(32,175,3,2,3,1,'Shatsu no jukei-sha','Camisa de presidiário velha e rasgada, pode ser usada como disfarce',17,10,2,0),
(33,176,3,3,4,1,'Shima moyo no zubon','Calça listrada, vermelho e branco',18,10,3,0),
(34,131,3,4,5,1,'Pankubutsu','Botas de couro preto com detalhes de metal',19,10,4,0),
(35,74,3,5,6,1,'Rezagurobu','Luvas de couro',20,10,5,0),
(36,153,3,6,7,1,'Kawa no obakoto','Sobretudo de couro com detalhes de metal',21,10,6,0),
(37,39,1,1,1,1,'Naifu','Uma faca sem dentes',22,10,9,1),
(38,163,2,1,3,1,'Ransu','Lança de ferro',22,10,10,2),
(39,43,1,1,6,1,'Migite ni ju','Pistola para mão direita',22,10,7,3),
(40,43,1,1,6,1,'Hidarite no tame no pisutoru','Pistola para mão esquerda',22,10,8,3),
(41,5,3,2,2,1,'Karafurushirudo','Escudo de ferro pintado',22,10,8,0),
(42,82,3,1,2,1,'Kokoro no megane','Óculos vermelho em formato de coração',23,10,1,0),
(43,177,3,2,3,1,'Midori no shatsu','Camiseta verde',24,10,2,0),
(44,178,3,3,4,1,'Budo-yo no pantsu','Calça feita para prática de artes marciais',25,10,3,0),
(45,136,3,4,5,1,'Berubetto no butsu','Botas cobertas de veludo verde',26,10,4,0),
(46,180,3,5,6,1,'Murasaki no tebukuro','Luvas de couro tingidas de roxo',27,10,5,0),
(47,153,3,6,7,1,'Aoi kaba','Uma capa de tecido comum na cor azul',28,10,6,0),
(48,35,1,1,1,1,'Saya-tsuki-gatana','Katana com bainha',29,10,9,1),
(49,29,2,1,3,1,'Ryoba no ono','Machado gigante com dois gumes de corte.',29,10,10,2),
(50,58,2,1,5,1,'Pachinko Ginga','Estilingue de madeira',29,10,10,3),
(51,1,3,2,2,1,'Hoshi ga tsuite iru tate','Escudo de ferro com uma estrela desenhada',29,10,8,0),
(52,68,3,1,2,1,'Gantai','Tapa olho',30,10,1,0),
(53,193,3,2,3,1,'Kahei shatsu','Camisa floral',31,10,2,0),
(54,179,3,3,4,1,'Beruto budo to pantsu','Calça feita para prática de artes marciais',32,10,3,0),
(55,78,3,4,5,1,'Mokusei surippa','Chinelo de madeira',33,10,4,0),
(56,74,3,5,6,1,'Orenjigurobu','Luvas de couro tingidas de laranja',34,10,5,0),
(57,151,3,6,7,1,'Reddofudo','Tecido vermelho que pode ser usado como capa',35,10,6,0),
(58,34,1,1,1,1,'Katanaburakku','Katana feita de metal negro',36,10,9,1),
(59,162,1,1,2,1,'Toge batto','Bastão de ferro cheio de espinhos de aço',36,10,7,2),
(60,54,2,1,5,1,'Acheri','Arco e flecha',36,10,10,3),
(61,15,3,2,2,1,'Suchirushirudo','Escudo de aço',36,10,8,0),
(62,83,3,1,2,1,'Boshi','Boné preto',37,10,1,0),
(63,183,3,2,3,1,'Midori no shatsu','Camisa verde com o desenho de uma caveira',38,10,2,0),
(64,176,3,3,4,1,'Bamyudaburu','Bermudas azuis com uma faixa na cintura',39,10,3,0),
(65,135,3,4,5,1,'Nozurupierobutsu','Botas com a ponta inclunada',40,10,4,0),
(66,185,3,5,6,1,'Gurinsuribu','Luvas verdes com detalhes pretos.',41,10,5,0),
(67,157,3,6,7,1,'Kuro no obakoto','Sobretudo preto',42,10,6,0),
(68,33,1,1,1,1,'Naminohira Kiyosuke','Katana forjada no Novo Mundo',43,10,9,1),
(69,161,1,1,2,1,'Fukku','Gancho dourado',43,10,7,2),
(70,51,2,1,5,1,'Kabuto','Estilingue verde gigante',43,10,10,3),
(71,12,3,2,2,1,'Kogane no tate no chesu','Escudo de aço pintado em tons de dourado',43,10,8,0),
(72,142,3,1,2,1,'Chesu o suru','Chapéu pintado de branco e vermelho',44,10,1,0),
(73,87,3,2,3,1,'Kogane no yoroi','Armadura dourada',45,10,2,0),
(74,186,3,3,4,1,'Zubon','Calças compridas de linho preto',46,10,3,0),
(75,79,3,4,5,1,'Buskin','Coturno de couro marrom',47,10,4,0),
(76,187,3,5,6,1,'Tebukuro jukei-sha','Luvas de couro refocçado',48,10,5,0),
(77,159,3,6,7,1,'Omoni panku','Sobretudo preto com detalhes de metal e cobertura interna laranja',49,10,6,0),
(78,34,1,1,1,1,'Sagami no Kami Masatsune','Katana de aço negro forjada no Novo Mundo',50,10,9,1),
(79,160,1,1,2,1,'Batto','Bastão de aço',50,10,7,2),
(80,51,2,1,5,1,'Kuro Kabuto','Estilingue preto gigante',50,10,10,3),
(81,7,3,2,2,1,'Kogane no tate','Escudo dourado',50,10,8,0),
(82,139,3,1,2,2,'Kyoka sa reta toppa','Cartola revestida por dentro, duplamente reforçada',7,30,1,0),
(83,212,3,2,3,2,'Camisa de linho azul','Camisa de linho bastante leve e confortável',6,30,2,0),
(84,222,3,3,4,2,'Pantsu wa hokyo','Calça de couro preto',5,30,3,0),
(85,189,3,4,5,2,'Butsu','Botas reforçadas',4,30,4,0),
(86,72,3,5,6,2,'Tebukuro','Luvas reforçadas',3,30,5,0),
(87,173,3,6,7,2,'Mofu wa hokyo','Cobertor que pode ser usado com capa',2,30,6,0),
(88,144,3,1,2,2,'Hiko-shi no boshi','Chapéu de aviador',14,30,1,0),
(89,84,3,2,3,2,'Kyoka sa reta aka shatsu','Camisa vermelha sem mangas',13,30,2,0),
(90,186,3,3,4,2,'Kuroi chairo no zubon','Calça leve e bem resistente',12,30,3,0),
(91,77,3,4,5,2,'Kuroi butsu o hokyo','Botas de couro na cor preta',11,30,4,0),
(92,71,3,5,6,2,'Kuroi tebukuro','Uma luva preta',10,30,5,0),
(93,181,3,6,7,2,'Aoi kaba','Capa azul revestida com um tecido amarelo por dentro.',9,30,6,0),
(94,200,3,1,2,2,'Kiiro no sukafu','Lenço amarelo para o pescoço',21,30,1,0),
(95,210,3,2,3,2,'Sode ga tsuite iru aoi shatsu','Camisa azul',20,30,2,0),
(96,226,3,3,4,2,'Kuro kawa no zubon','Calça de couro',19,30,3,0),
(97,131,3,4,5,2,'Pankubutsu kyoka','Botas de couro preto com detalhes de metal',18,30,4,0),
(98,74,3,5,6,2,'Kawa tebukuro wa hokyo','Luvas de couro',17,30,5,0),
(99,153,3,6,7,2,'Kuroi gaito kyoka','Sobretudo de couro com detalhes de metal',16,30,6,0),
(100,82,3,1,2,2,'Kokoro no megane','Óculos vermelho em formato de coração',28,30,1,0),
(101,177,3,2,3,2,'Midori no shatsu','Camiseta verde',27,30,2,0),
(102,178,3,3,4,2,'Budo-yo no pantsu','Calça feita para prática de artes marciais',26,30,3,0),
(103,136,3,4,5,2,'Berubetto no butsu','Botas cobertas de veludo verde',25,30,4,0),
(104,180,3,5,6,2,'Murasaki no tebukuro','Luvas de couro tingidas de roxo',24,30,5,0),
(105,153,3,6,7,2,'Aoi kaba','Uma capa de tecido comum na cor azul',23,30,6,0),
(106,191,3,1,2,2,'Katsura','Peruca encaracolada branca',35,30,1,0),
(107,204,3,2,3,2,'Doragon jaketto','Camisa verde e jaqueta cinza com dois dragões desenhados',34,30,2,0),
(108,229,3,3,4,2,'Burujinzu','Calça jeans',33,30,3,0),
(109,230,3,4,5,2,'Coturno chairo','Coturno de couro marrom',32,30,4,0),
(110,180,3,5,6,2,'Aoi kawa tebukuro','Luvas de couro tingidas de azul',31,30,5,0),
(111,219,3,6,7,2,'Furui aoi manto','Uma capa azul bastante rasgada e envelhecida',30,30,6,0),
(112,197,3,1,2,2,'Boshi farao','Chapéu listrado de verde e amarelo que lembra os artefatos usados pelos antigos faraós',42,30,1,0),
(113,228,3,2,3,2,'Kuro no chokki','Colete preto',41,30,2,0),
(114,231,3,3,4,2,'Bururinen no zubon','Calça de linho azul',40,30,3,0),
(115,129,3,4,5,2,'Kutsu no shakai','Sapato social com fivela',39,30,4,0),
(116,227,3,5,6,2,'Naga tebukuro','Luvas de couro mais compridas que o normal',38,30,5,0),
(117,193,3,6,7,2,'Shatsufudo','Camisa floral usada por cima de outra camisa',37,30,6,0),
(118,207,3,1,2,2,'Kazaguruma no aru boshi','Chapéu policial com um catavento preso em cima',49,30,1,0),
(119,206,3,2,3,2,'Rezabesuto','Colete de couro marrom',48,30,2,0),
(120,174,3,3,4,2,'Beruto-tsuki pantsu','Calças compridas de couro com um cinto',47,30,3,0),
(121,208,3,4,5,2,'Buskin kyoka','Coturno de couro marrom',46,30,4,0),
(122,187,3,5,6,2,'Kawa tebukuro wa hokyo','Luvas de couro reforçado',45,30,5,0),
(123,224,3,6,7,2,'Burakkurezakesu','Capa de couro preto',44,30,6,0),
(124,139,3,1,2,2,'Kyoka sa reta toppa','Cartola revestida por dentro, duplamente reforçada',7,30,1,0),
(125,212,3,2,3,2,'Camisa de linho azul','Camisa de linho bastante leve e confortável',6,30,2,0),
(126,222,3,3,4,2,'Pantsu wa hokyo','Calça de couro preto',5,30,3,0),
(127,189,3,4,5,2,'Butsu','Botas reforçadas',4,30,4,0),
(128,72,3,5,6,2,'Tebukuro','Luvas reforçadas',3,30,5,0),
(129,173,3,6,7,2,'Mofu wa hokyo','Cobertor que pode ser usado com capa',2,30,6,0),
(130,144,3,1,2,2,'Hiko-shi no boshi','Chapéu de aviador',14,30,1,0),
(131,84,3,2,3,2,'Kyoka sa reta aka shatsu','Camisa vermelha sem mangas',13,30,2,0),
(132,186,3,3,4,2,'Kuroi chairo no zubon','Calça leve e bem resistente',12,30,3,0),
(133,77,3,4,5,2,'Kuroi butsu o hokyo','Botas de couro na cor preta',11,30,4,0),
(134,71,3,5,6,2,'Kuroi tebukuro','Uma luva preta',10,30,5,0),
(135,181,3,6,7,2,'Aoi kaba','Capa azul revestida com um tecido amarelo por dentro.',9,30,6,0),
(136,200,3,1,2,2,'Kiiro no sukafu','Lenço amarelo para o pescoço',21,30,1,0),
(137,210,3,2,3,2,'Sode ga tsuite iru aoi shatsu','Camisa azul',20,30,2,0),
(138,226,3,3,4,2,'Kuro kawa no zubon','Calça de couro',19,30,3,0),
(139,131,3,4,5,2,'Pankubutsu kyoka','Botas de couro preto com detalhes de metal',18,30,4,0),
(140,74,3,5,6,2,'Kawa tebukuro wa hokyo','Luvas de couro',17,30,5,0),
(141,153,3,6,7,2,'Kuroi gaito kyoka','Sobretudo de couro com detalhes de metal',16,30,6,0),
(142,82,3,1,2,2,'Kokoro no megane','Óculos vermelho em formato de coração',28,30,1,0),
(143,177,3,2,3,2,'Midori no shatsu','Camiseta verde',27,30,2,0),
(144,178,3,3,4,2,'Budo-yo no pantsu','Calça feita para prática de artes marciais',26,30,3,0),
(145,136,3,4,5,2,'Berubetto no butsu','Botas cobertas de veludo verde',25,30,4,0),
(146,180,3,5,6,2,'Murasaki no tebukuro','Luvas de couro tingidas de roxo',24,30,5,0),
(147,153,3,6,7,2,'Aoi kaba','Uma capa de tecido comum na cor azul',23,30,6,0),
(148,191,3,1,2,2,'Katsura','Peruca encaracolada branca',35,30,1,0),
(149,204,3,2,3,2,'Doragon jaketto','Camisa verde e jaqueta cinza com dois dragões desenhados',34,30,2,0),
(150,229,3,3,4,2,'Burujinzu','Calça jeans',33,30,3,0),
(151,230,3,4,5,2,'Coturno chairo','Coturno de couro marrom',32,30,4,0),
(152,180,3,5,6,2,'Aoi kawa tebukuro','Luvas de couro tingidas de azul',31,30,5,0),
(153,219,3,6,7,2,'Furui aoi manto','Uma capa azul bastante rasgada e envelhecida',30,30,6,0),
(154,197,3,1,2,2,'Boshi farao','Chapéu listrado de verde e amarelo que lembra os artefatos usados pelos antigos faraós',42,30,1,0),
(155,228,3,2,3,2,'Kuro no chokki','Colete preto',41,30,2,0),
(156,231,3,3,4,2,'Bururinen no zubon','Calça de linho azul',40,30,3,0),
(157,129,3,4,5,2,'Kutsu no shakai','Sapato social com fivela',39,30,4,0),
(158,227,3,5,6,2,'Naga tebukuro','Luvas de couro mais compridas que o normal',38,30,5,0),
(159,193,3,6,7,2,'Shatsufudo','Camisa floral usada por cima de outra camisa',37,30,6,0),
(160,207,3,1,2,2,'Kazaguruma no aru boshi','Chapéu policial com um catavento preso em cima',49,30,1,0),
(161,206,3,2,3,2,'Rezabesuto','Colete de couro marrom',48,30,2,0),
(162,174,3,3,4,2,'Beruto-tsuki pantsu','Calças compridas de couro com um cinto',47,30,3,0),
(163,208,3,4,5,2,'Buskin kyoka','Coturno de couro marrom',46,30,4,0),
(164,187,3,5,6,2,'Kawa tebukuro wa hokyo','Luvas de couro reforçado',45,30,5,0),
(165,224,3,6,7,2,'Burakkurezakesu','Capa de couro preto',44,30,6,0),
(166,147,3,1,2,2,'Tetsukamen','Máscara de ferro',50,30,1,0),
(167,177,3,2,3,2,'Midori no shatsu','Camiseta verde sem mangas',50,30,2,0),
(168,202,3,3,4,2,'Shiroi rinen no pantsu','Calças de linho branco',50,30,3,0),
(169,221,3,4,5,2,'Sunobutsu','Bota de couro expesso, perfeita para lugares congelados',50,30,4,0),
(170,73,3,5,6,2,'Shiroi tebukuro o hokyo','Luvas de couro branco reforçado',50,30,5,0),
(171,152,3,6,7,2,'Kuro manto','Capa negra com detalhes dourados',50,30,6,0),
(172,232,1,1,1,2,'Osafune Arimitsu','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',1,30,9,1),
(173,233,1,1,1,2,'Sasaki Ippo I','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',2,30,9,1),
(174,234,1,1,1,2,'Kashu Ieyoshi','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',3,30,9,1),
(175,235,1,1,1,2,'Kashu Ietada','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',4,30,9,1),
(176,236,1,1,1,2,'Seki Kanekuni','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',5,30,9,1),
(177,237,1,1,1,2,'Hachiya Kanesada','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',6,30,9,1),
(178,238,1,1,1,2,'Seki Kanetoki','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',7,30,9,1),
(179,239,1,1,1,2,'Seki Kaneoto','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',8,30,9,1),
(180,240,1,1,1,2,'Seki Kanemichi','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',9,30,9,1),
(181,241,1,1,1,2,'Sagami no Kami Kaneyasu','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',10,30,9,1),
(182,242,1,1,1,2,'Kozuke no Kami Kanesada','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',11,30,9,1),
(183,243,1,1,1,2,'Shimousa no Daijo Kanemasa','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',12,30,9,1),
(184,244,1,1,1,2,'Komatsu Kanemaki','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',13,30,9,1),
(185,245,1,1,1,2,'Tegai Kanesada','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',14,30,9,1),
(186,246,1,0,0,2,'Kawachi no Kami Tsutsusada','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',15,30,9,0),
(187,247,1,1,1,2,'Naminohira Kiyosuke','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',16,30,9,0),
(188,248,1,1,1,2,'Akasaka Senjuin Kuninaga','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria	',17,30,9,1),
(189,249,1,1,1,2,'Uda Kunifusa','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',18,30,9,1),
(190,250,1,1,1,2,'Satsuma Kunihira','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',19,30,9,1),
(191,251,1,1,1,2,'Kawashima Kunihira','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',20,30,9,1),
(192,252,1,1,1,2,'Hojoji Kuniyoshi','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',21,30,9,1),
(193,237,1,1,1,2,'Matsuyama Kuniteru','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',22,30,9,1),
(194,238,1,1,1,2,'Yamato no Kami Kuniyuki','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',23,30,9,1),
(195,239,1,1,1,2,'Nisshu Kunitomi','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',24,30,9,1),
(196,240,1,1,1,2,'Namihira Shigeyoshi','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',25,30,9,1),
(197,241,1,1,1,2,'Nanki Shigekuni II','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',26,30,9,1),
(198,242,1,1,1,2,'Iga Shizumasa','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',27,30,9,1),
(199,243,1,1,1,2,'Seki Jumyo','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',28,30,9,1),
(200,244,1,1,1,2,'Musashi Sukechika','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',29,30,9,1)
ON DUPLICATE KEY UPDATE `img`=VALUES(`img`), `cat_dano`=VALUES(`cat_dano`), `b_1`=VALUES(`b_1`), `b_2`=VALUES(`b_2`), `categoria`=VALUES(`categoria`), `nome`=VALUES(`nome`), `descricao`=VALUES(`descricao`), `lvl`=VALUES(`lvl`), `treino_max`=VALUES(`treino_max`), `slot`=VALUES(`slot`), `requisito`=VALUES(`requisito`);
INSERT INTO `tb_equipamentos` (`item`,`img`,`cat_dano`,`b_1`,`b_2`,`categoria`,`nome`,`descricao`,`lvl`,`treino_max`,`slot`,`requisito`) VALUES
(201,245,1,1,1,2,'Dewa no Kami Sukeshige','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',30,30,9,1),
(202,246,1,1,1,2,'Shichibe Yusada','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',31,30,9,1),
(203,247,1,1,1,2,'Etchu no Kami Takahira','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',32,30,9,1),
(204,248,1,1,1,2,'Echigo no Kami Tadamichi','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',33,30,9,1),
(205,249,1,1,1,2,'Mutsu no Kami Tameyasu I','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',34,30,9,1),
(206,250,1,1,1,2,'Shimosaka Tametoshi','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',35,30,9,1),
(207,251,1,1,1,2,'Soshuu Tsunaie','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',36,30,9,1),
(208,252,1,1,1,2,'Osafune Tsuneie I','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',37,30,9,1),
(209,220,1,1,1,2,'Osafune Tsuneie II','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',38,30,9,1),
(210,33,1,1,1,2,'Mutsu no Kami Terumasa','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',39,30,9,1),
(211,34,1,1,1,2,'Takada Teruyuki','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',40,30,9,1),
(212,35,1,1,1,2,'Seki Nagatoshi','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',41,30,9,1),
(213,40,1,1,1,2,'Settsu no Kami Nagashige I','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',42,30,9,1),
(214,237,1,1,1,2,'Osafune Hisamitsu','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',43,30,9,1),
(215,238,1,1,1,2,'Kozuke no Kami Hisakuni','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',44,30,9,1),
(216,239,1,1,1,2,'Senjuin Hironaga','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',45,30,9,1),
(217,240,1,1,1,2,'Aki Hirotaka I','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',46,30,9,1),
(218,241,1,1,1,2,'Shinano no Kami Hirokane I','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',47,30,9,1),
(219,242,1,1,1,2,'Namihira Hiroyasu','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',48,30,9,1),
(220,243,1,1,1,2,'Dotanuki Masakuni','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',49,30,9,1),
(221,244,1,1,1,2,'Mihara Masachika','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',50,30,9,1),
(222,245,2,1,1,2,'Ishimichi Masatoshi','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',5,30,10,1),
(223,246,2,1,1,2,'Bungo no Kami Shozen','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',10,30,10,1),
(224,247,2,1,1,2,'Sagami no Kami Masatsune I','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',15,30,10,1),
(225,248,2,1,1,2,'Wakasa no Kami Michitoki','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',20,30,10,1),
(226,249,2,1,1,2,'Shimousa no Daijo Muneyoshi','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',25,30,10,1),
(227,250,2,1,1,2,'Taira Morikata','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',30,30,10,1),
(228,251,2,1,1,2,'Soshu Yasuharu','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',35,30,10,1),
(229,252,2,1,1,2,'Shimohara Yasushige I','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',40,30,10,1),
(230,33,2,1,1,2,'Yamato no Kami Yasuyuki','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',45,30,10,1),
(231,35,2,1,1,2,'Fujishima Yukimitsu','Espada criada como resultado da mistura de qualidade entre lâminas de wazamonos, ryowazamonos e owazamonos. Existem 60 espadas nessa categoria',50,30,10,1),
(232,45,1,1,6,2,'Pistola nível 1','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',1,30,7,3),
(233,45,1,1,6,2,'Pistola nível 2','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',2,30,8,3),
(234,45,1,1,6,2,'Pistola nível 3','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',3,30,7,3),
(235,45,1,1,6,2,'Pistola nível 4','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',4,30,8,3),
(236,45,1,1,6,2,'Pistola nível 5','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',5,30,7,3),
(237,45,1,1,6,2,'Pistola nível 6','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',6,30,8,3),
(238,45,1,1,6,2,'Pistola nível 7','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',7,30,7,3),
(239,45,1,1,6,2,'Pistola nível 8','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',8,30,8,3),
(240,45,1,1,6,2,'Pistola nível 9','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',9,30,7,3),
(241,45,1,1,6,2,'Pistola nível 10','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',10,30,8,3),
(242,45,1,1,6,2,'Pistola nível 11','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',11,30,7,3),
(243,45,1,1,6,2,'Pistola nível 12','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',12,30,8,3),
(244,45,1,1,6,2,'Pistola nível 13','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',13,30,7,3),
(245,45,1,1,6,2,'Pistola nível 14','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',14,30,8,3),
(246,45,1,1,6,2,'Pistola nível 15','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',15,30,7,3),
(247,45,1,1,6,2,'Pistola nível 16','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',16,30,8,3),
(248,45,1,1,6,2,'Pistola nível 17','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',17,30,7,3),
(249,45,1,1,6,2,'Pistola nível 18','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',18,30,8,3),
(250,45,1,1,6,2,'Pistola nível 19','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',19,30,7,3),
(251,45,1,1,6,2,'Pistola nível 20','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',20,30,8,3),
(252,45,1,1,6,2,'Pistola nível 21','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',21,30,7,3),
(253,45,1,1,6,2,'Pistola nível 22','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',22,30,8,3),
(254,45,1,1,6,2,'Pistola nível 23','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',23,30,7,3),
(255,45,1,1,6,2,'Pistola nível 24','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',24,30,8,3),
(256,45,1,1,6,2,'Pistola nível 25','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',25,30,7,3),
(257,45,1,1,6,2,'Pistola nível 26','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',26,30,8,3),
(258,45,1,1,6,2,'Pistola nível 27','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',27,30,7,3),
(259,45,1,1,6,2,'Pistola nível 28','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',28,30,8,3),
(260,45,1,1,6,2,'Pistola nível 29','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',29,30,7,3),
(261,45,1,1,6,2,'Pistola nível 30','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',30,30,8,3),
(262,45,1,1,6,2,'Pistola nível 31','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',31,30,7,3),
(263,45,1,1,6,2,'Pistola nível 32','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',32,30,8,3),
(264,45,1,1,6,2,'Pistola nível 33','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',33,30,7,3),
(265,45,1,1,6,2,'Pistola nível 34','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',34,30,8,3),
(266,45,1,1,6,2,'Pistola nível 35','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',35,30,7,3),
(267,45,1,1,6,2,'Pistola nível 36','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',36,30,8,3),
(268,45,1,1,6,2,'Pistola nível 37','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',37,30,7,3),
(269,45,1,1,6,2,'Pistola nível 38','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',38,30,8,3),
(270,45,1,1,6,2,'Pistola nível 39','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',39,30,7,3),
(271,45,1,1,6,2,'Pistola nível 40','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',40,30,8,3),
(272,45,1,1,6,2,'Pistola nível 41','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',41,30,7,3),
(273,45,1,1,6,2,'Pistola nível 42','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',42,30,8,3),
(274,45,1,1,6,2,'Pistola nível 43','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',43,30,7,3),
(275,45,1,1,6,2,'Pistola nível 44','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',44,30,8,3),
(276,45,1,1,6,2,'Pistola nível 45','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',45,30,7,3),
(277,45,1,1,6,2,'Pistola nível 46','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',46,30,8,3),
(278,45,1,1,6,2,'Pistola nível 47','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',47,30,7,3),
(279,45,1,1,6,2,'Pistola nível 48','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',48,30,8,3),
(280,45,1,1,6,2,'Pistola nível 49','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',49,30,7,3),
(281,45,1,1,6,2,'Pistola nível 50','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',50,30,8,3),
(282,46,2,1,5,2,'Espingarda nível 5','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',5,30,10,3),
(283,46,2,1,5,2,'Espingarda nível 10','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',10,30,10,3),
(284,46,2,1,5,2,'Espingarda nível 15','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',15,30,10,3),
(285,46,2,1,5,2,'Espingarda nível 20','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',20,30,10,3),
(286,46,2,1,5,2,'Espingarda nível 25','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',25,30,10,3),
(287,46,2,1,5,2,'Espingarda nível 30','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',30,30,10,3),
(288,46,2,1,5,2,'Espingarda nível 35','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',35,30,10,3),
(289,46,2,1,5,2,'Espingarda nível 40','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',40,30,10,3),
(290,46,2,1,5,2,'Espingarda nível 45','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',45,30,10,3),
(291,46,2,1,5,2,'Espingarda nível 50','Arma criada como resultado da mistura de qualidade entre materiais de Calibrated weapon, Most calibrated weapon e Very calibrated weapon.',50,30,10,3),
(292,30,1,1,2,2,'Machado nível 1','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',1,30,7,2),
(293,31,1,1,2,2,'Machado nível 2','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',2,30,8,2),
(294,340,1,1,2,2,'Machado nível 3','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',3,30,7,2),
(295,29,1,1,2,2,'Machado nível 4','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',4,30,8,2),
(296,32,1,1,2,2,'Machado nível 5','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',5,30,7,2),
(297,353,1,1,2,2,'Neko no tsume nível 6','Garras de gato. Luva com uma espada fixada na ponta de cada dedo.<br>Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',6,30,8,2),
(298,355,1,1,2,2,'Neko no tsume nível 7','Garras de gato. Luva com uma espada fixada na ponta de cada dedo.<br>Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',7,30,7,2),
(299,354,1,1,2,2,'Neko no tsume nível 8','Garras de gato. Luva com uma espada fixada na ponta de cada dedo.<br>Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',8,30,8,2),
(300,352,1,1,2,2,'Neko no tsume nível 9','Garras de gato. Luva com uma espada fixada na ponta de cada dedo.<br>Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',9,30,7,2),
(301,351,1,1,2,2,'Neko no tsume nível 10','Garras de gato. Luva com uma espada fixada na ponta de cada dedo.<br>Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',10,30,8,2),
(302,160,1,1,2,2,'Bastão nível 11','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',11,30,7,2),
(303,347,1,1,2,2,'Bastão nível 12','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',12,30,8,2),
(304,348,1,1,2,2,'Bastão nível 13','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',13,30,7,2),
(305,346,1,1,2,2,'Bastão nível 14','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',14,30,8,2),
(306,345,1,1,2,2,'Bastão nível 15','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',15,30,7,2),
(307,356,1,1,2,2,'Gancho nível 16','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',16,30,8,2),
(308,357,1,1,2,2,'Gancho nível 17','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',17,30,7,2),
(309,161,1,1,2,2,'Gancho nível 18','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',18,30,8,2),
(310,350,1,1,2,2,'Gancho nível 19','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',19,30,7,2),
(311,349,1,1,2,2,'Gancho nível 20','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',20,30,8,2),
(312,162,1,1,2,2,'Toge batto nível 21','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',21,30,7,2),
(313,162,1,1,2,2,'Toge batto nível 22','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',22,30,8,2),
(314,162,1,1,2,2,'Toge batto nível 23','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',23,30,7,2),
(315,162,1,1,2,2,'Toge batto nível 24','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',24,30,8,2),
(316,162,1,1,2,2,'Toge batto nível 25','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',25,30,7,2),
(317,163,1,1,2,2,'Ransu nível 26','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',26,30,8,2),
(318,163,1,1,2,2,'Ransu nível 27','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',27,30,7,2),
(319,163,1,1,2,2,'Ransu nível 28','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',28,30,8,2),
(320,163,1,1,2,2,'Ransu nível 29','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',29,30,7,2),
(321,163,1,1,2,2,'Ransu nível 30','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',30,30,8,2),
(322,192,1,1,2,2,'Sakusofon nível 31','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',31,30,7,2),
(323,192,1,1,2,2,'Sakusofon nível 32','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',32,30,8,2),
(324,192,1,1,2,2,'Sakusofon nível 33','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',33,30,7,2),
(325,192,1,1,2,2,'Sakusofon nível 34','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',34,30,8,2),
(326,192,1,1,2,2,'Sakusofon nível 35','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',35,30,7,2),
(327,30,1,1,2,2,'Machado nível 36','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',36,30,8,2),
(328,31,1,1,2,2,'Machado nível 37','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',37,30,7,2),
(329,340,1,1,2,2,'Machado nível 38','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',38,30,8,2),
(330,29,1,1,2,2,'Machado nível 39','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',39,30,7,2),
(331,32,1,1,2,2,'Machado nível 40','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',40,30,8,2),
(332,358,1,1,2,2,'Kabu-dashi nível 41','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',41,30,7,2),
(333,358,1,1,2,2,'Kabu-dashi nível 42','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',42,30,8,2),
(334,361,1,1,2,2,'Kabu-dashi nível 43','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',43,30,7,2),
(335,360,1,1,2,2,'Kabu-dashi nível 44','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',44,30,8,2),
(336,359,1,1,2,2,'Kabu-dashi-dashiola nível 45','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',45,30,7,2),
(337,362,1,1,2,2,'Martelo de 1 tonelada','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',46,30,8,2),
(338,363,1,1,2,2,'Martelo de 2 toneladas','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',47,30,7,2),
(339,364,1,1,2,2,'Martelo de 5 toneladas','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',48,30,8,2),
(340,365,1,1,2,2,'Martelo de 8 toneladas','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',49,30,7,2),
(341,366,1,1,2,2,'Martelo de 10 toneladas','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',50,30,8,2),
(342,163,2,1,3,2,'Lança de duas mãos nível 5','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',5,30,10,2),
(343,29,2,1,3,2,'Machado de duas mãos nível 10','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',10,30,10,2),
(344,162,2,1,3,2,'Tsue no toge nível 15','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',15,30,10,2),
(345,32,2,1,3,2,'Machado de duas mãos nível 20','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',20,30,10,2),
(346,75,2,1,3,2,'Neko no tsume nível 25','Garras de gato. Par de luvas com uma espada fixada na ponta de cada dedo.<br>Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',25,30,10,2),
(347,362,2,1,3,2,'Martelo 1 tonelada de duas mãos','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',30,30,10,2),
(348,363,2,1,3,2,'Martelo 2 toneladas de duas mãos','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',35,30,10,2),
(349,364,2,1,3,2,'Martelo 5 toneladas de duas mãos','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',40,30,10,2),
(350,365,2,1,3,2,'Martelo 8 toneladas de duas mãos','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',45,30,10,2),
(351,366,2,1,3,2,'Martelo 10 toneladas de duas mãos','Arma criada como resultado da mistura de qualidade entre materiais de Enhanced weapon, Most Enhanced weapon e Very Enhanced weapon.',50,30,10,2),
(352,1,3,2,2,2,'Escudo nível 1','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',1,30,8,0),
(353,2,3,2,2,2,'Escudo nível 2','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',2,30,8,0),
(354,3,3,2,2,2,'Escudo nível 3','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',3,30,8,0),
(355,4,3,2,2,2,'Escudo nível 4','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',4,30,8,0),
(356,5,3,2,2,2,'Escudo nível 5','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',5,30,8,0),
(357,6,3,2,2,2,'Escudo nível 6','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',6,30,8,0),
(358,9,3,2,2,2,'Escudo nível 7','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',7,30,8,0),
(359,10,3,2,2,2,'Escudo nível 8','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',8,30,8,0),
(360,11,3,2,2,2,'Escudo nível 9','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',9,30,8,0),
(361,12,3,2,2,2,'Escudo nível 10','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',10,30,8,0),
(362,14,3,2,2,2,'Escudo nível 11','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',11,30,8,0),
(363,15,3,2,2,2,'Escudo nível 12','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',12,30,8,0),
(364,16,3,2,2,2,'Escudo nível 13','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',13,30,8,0),
(365,57,3,2,2,2,'Escudo nível 14','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',14,30,8,0),
(366,1,3,2,2,2,'Escudo nível 15','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',15,30,8,0),
(367,2,3,2,2,2,'Escudo nível 16','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',16,30,8,0),
(368,3,3,2,2,2,'Escudo nível 17','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',17,30,8,0),
(369,4,3,2,2,2,'Escudo nível 18','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',18,30,8,0),
(370,5,3,2,2,2,'Escudo nível 19','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',19,30,8,0),
(371,6,3,2,2,2,'Escudo nível 20','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',20,30,8,0),
(372,7,3,2,2,2,'Escudo nível 21','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',21,30,8,0),
(373,9,3,2,2,2,'Escudo nível 22','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',22,30,8,0),
(374,10,3,2,2,2,'Escudo nível 23','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',23,30,8,0),
(375,11,3,2,2,2,'Escudo nível 24','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',24,30,8,0),
(376,12,3,2,2,2,'Escudo nível 25','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',25,30,8,0),
(377,14,3,2,2,2,'Escudo nível 26','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',26,30,8,0),
(378,15,3,2,2,2,'Escudo nível 27','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',27,30,8,0),
(379,16,3,2,2,2,'Escudo nível 28','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',28,30,8,0),
(380,3,3,2,2,2,'Escudo nível 29','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',29,30,8,0),
(381,4,3,2,2,2,'Escudo nível 30','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',30,30,8,0),
(382,5,3,2,2,2,'Escudo nível 31','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',31,30,8,0),
(383,6,3,2,2,2,'Escudo nível 32','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',32,30,8,0),
(384,7,3,2,2,2,'Escudo nível 33','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',33,30,8,0),
(385,8,3,2,2,2,'Escudo nível 34','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',34,30,8,0),
(386,9,3,2,2,2,'Escudo nível 35','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',35,30,8,0),
(387,10,3,2,2,2,'Escudo nível 36','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',36,30,8,0),
(388,11,3,2,2,2,'Escudo nível 37','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',37,30,8,0),
(389,12,3,2,2,2,'Escudo nível 38','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',38,30,8,0),
(390,13,3,2,2,2,'Escudo nível 39','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',39,30,8,0),
(391,14,3,2,2,2,'Escudo nível 40','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',40,30,8,0),
(392,15,3,2,2,2,'Escudo nível 41','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',41,30,8,0),
(393,16,3,2,2,2,'Escudo nível 42','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',42,30,8,0),
(394,57,3,2,2,2,'Escudo nível 43','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',43,30,8,0),
(395,3,3,2,2,2,'Escudo nível 44','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',44,30,8,0),
(396,4,3,2,2,2,'Escudo nível 45','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',45,30,8,0),
(397,15,3,2,2,2,'Escudo nível 46','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',46,30,8,0),
(398,7,3,2,2,2,'Escudo nível 47','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',47,30,8,0),
(399,8,3,2,2,2,'Escudo nível 48','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',48,30,8,0),
(400,12,3,2,2,2,'Escudo nível 49','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',49,30,8,0)
ON DUPLICATE KEY UPDATE `img`=VALUES(`img`), `cat_dano`=VALUES(`cat_dano`), `b_1`=VALUES(`b_1`), `b_2`=VALUES(`b_2`), `categoria`=VALUES(`categoria`), `nome`=VALUES(`nome`), `descricao`=VALUES(`descricao`), `lvl`=VALUES(`lvl`), `treino_max`=VALUES(`treino_max`), `slot`=VALUES(`slot`), `requisito`=VALUES(`requisito`);
INSERT INTO `tb_equipamentos` (`item`,`img`,`cat_dano`,`b_1`,`b_2`,`categoria`,`nome`,`descricao`,`lvl`,`treino_max`,`slot`,`requisito`) VALUES
(401,13,3,2,2,2,'Escudo nível 50','Escudo criado como resultado da mistura de qualidade entre materiais de Reinforced shield, Most Reinforced shield e Very Reinforced shield.',50,30,8,0),
(402,237,1,1,1,3,'Sasaki Ippo II','Uma Wazamono (Categoria de espadas afiadas, existem apenas 80 Wazamonos)',50,40,9,1),
(403,238,1,1,1,3,'Tegarayama Ujishige I','Uma Wazamono (Categoria de espadas afiadas, existem apenas 80 Wazamonos)',50,40,9,1),
(404,239,1,1,1,3,'Kashu Katsuie I','Uma Wazamono (Categoria de espadas afiadas, existem apenas 80 Wazamonos)',50,40,9,1),
(405,240,1,1,1,3,'Kashu Katsuie II','Uma Wazamono (Categoria de espadas afiadas, existem apenas 80 Wazamonos)',50,40,9,1),
(406,241,1,1,1,3,'Aizu Kanetomo I','Uma Wazamono (Categoria de espadas afiadas, existem apenas 80 Wazamonos)',50,40,9,1),
(407,242,1,1,1,3,'Kanetane','Uma Wazamono (Categoria de espadas afiadas, existem apenas 80 Wazamonos)',50,40,9,1),
(408,243,1,1,1,3,'Musashi no Kami Kanenaka','Uma Wazamono (Categoria de espadas afiadas, existem apenas 80 Wazamonos)',50,40,9,1),
(409,244,1,1,1,3,'Sakushu Kanekage','Uma Wazamono (Categoria de espadas afiadas, existem apenas 80 Wazamonos)',50,40,9,1),
(410,245,1,1,1,3,'Tsutsui Kiju','Uma Wazamono (Categoria de espadas afiadas, existem apenas 80 Wazamonos)',50,40,9,1),
(411,246,1,1,1,3,'Kanekuni I','Uma Wazamono (Categoria de espadas afiadas, existem apenas 80 Wazamonos)',50,40,9,1),
(412,30,1,1,2,3,'Furui kikori','Uma Enhanced Weapon (Categoria de armas reforçadas, existem apenas 80 Enhanced Weapon)',50,40,8,2),
(413,31,1,1,2,3,'Shirubatinba','Uma Enhanced Weapon (Categoria de armas reforçadas, existem apenas 80 Enhanced Weapon)',50,40,7,2),
(414,345,1,1,2,3,'Nagai kuroi batto','Uma Enhanced Weapon (Categoria de armas reforçadas, existem apenas 80 Enhanced Weapon)',50,40,8,2),
(415,346,1,1,2,3,'Nagai shiroi komori','Uma Enhanced Weapon (Categoria de armas reforçadas, existem apenas 80 Enhanced Weapon)',50,40,7,2),
(416,362,1,1,2,3,'Hanma 1-ton','Uma Enhanced Weapon (Categoria de armas reforçadas, existem apenas 80 Enhanced Weapon)',50,40,8,2),
(417,363,1,1,2,3,'Hanma 2-ton','Uma Enhanced Weapon (Categoria de armas reforçadas, existem apenas 80 Enhanced Weapon)',50,40,7,2),
(418,358,1,1,2,3,'Jinko kirikabu','Uma Enhanced Weapon (Categoria de armas reforçadas, existem apenas 80 Enhanced Weapon)',50,40,8,2),
(419,361,1,1,2,3,'SMetarunakkuru','Uma Enhanced Weapon (Categoria de armas reforçadas, existem apenas 80 Enhanced Weapon)',50,40,7,2),
(420,340,1,1,2,3,'Kuro ono','Uma Enhanced Weapon (Categoria de armas reforçadas, existem apenas 80 Enhanced Weapon)',50,40,8,2),
(421,32,1,1,2,3,'Koshitsu no ono','Uma Enhanced Weapon (Categoria de armas reforçadas, existem apenas 80 Enhanced Weapon)',50,40,7,2),
(422,42,1,1,6,3,'Pistola calibrada nível 1','Uma Calibrated Weapon (Categoria de pistolas calibradas, existem apenas 80 Calibrated Weapon)',50,40,7,3),
(423,42,1,1,6,3,'Pistola calibrada nível 2','Uma Calibrated Weapon (Categoria de pistolas calibradas, existem apenas 80 Calibrated Weapon)',50,40,8,3),
(424,42,1,1,6,3,'Pistola calibrada nível 3','Uma Calibrated Weapon (Categoria de pistolas calibradas, existem apenas 80 Calibrated Weapon)',50,40,7,3),
(425,42,1,1,6,3,'Pistola calibrada nível 4','Uma Calibrated Weapon (Categoria de pistolas calibradas, existem apenas 80 Calibrated Weapon)',50,40,8,3),
(426,42,1,1,6,3,'Pistola calibrada nível 5','Uma Calibrated Weapon (Categoria de pistolas calibradas, existem apenas 80 Calibrated Weapon)',50,40,7,3),
(427,42,1,1,6,3,'Pistola calibrada nível 6','Uma Calibrated Weapon (Categoria de pistolas calibradas, existem apenas 80 Calibrated Weapon)',50,40,8,3),
(428,42,1,1,6,3,'Pistola calibrada nível 7','Uma Calibrated Weapon (Categoria de pistolas calibradas, existem apenas 80 Calibrated Weapon)',50,40,7,3),
(429,42,1,1,6,3,'Pistola calibrada nível 8','Uma Calibrated Weapon (Categoria de pistolas calibradas, existem apenas 80 Calibrated Weapon)',50,40,8,3),
(430,42,1,1,6,3,'Pistola calibrada nível 9','Uma Calibrated Weapon (Categoria de pistolas calibradas, existem apenas 80 Calibrated Weapon)',50,40,7,3),
(431,42,1,1,6,3,'Pistola calibrada nível 10','Uma Calibrated Weapon (Categoria de pistolas calibradas, existem apenas 80 Calibrated Weapon)',50,40,8,3),
(432,1,3,2,2,3,'Escudo Reforçado nível 1','Um Reinforced Shield (Categoria de escudos reforçados, existem apenas 80 Reinforced Shield)',50,40,8,0),
(433,2,3,2,2,3,'Escudo Reforçado nível 2','Um Reinforced Shield (Categoria de escudos reforçados, existem apenas 80 Reinforced Shield)',50,40,8,0),
(434,3,3,2,2,3,'Escudo Reforçado nível 3','Um Reinforced Shield (Categoria de escudos reforçados, existem apenas 80 Reinforced Shield)',50,40,8,0),
(435,4,3,2,2,3,'Escudo Reforçado nível 4','Um Reinforced Shield (Categoria de escudos reforçados, existem apenas 80 Reinforced Shield)',50,40,8,0),
(436,5,3,2,2,3,'Escudo Reforçado nível 5','Um Reinforced Shield (Categoria de escudos reforçados, existem apenas 80 Reinforced Shield)',50,40,8,0),
(437,6,3,2,2,3,'Escudo Reforçado nível 6','Um Reinforced Shield (Categoria de escudos reforçados, existem apenas 80 Reinforced Shield)',50,40,8,0),
(438,7,3,2,2,3,'Escudo Reforçado nível 7','Um Reinforced Shield (Categoria de escudos reforçados, existem apenas 80 Reinforced Shield)',50,40,8,0),
(439,8,3,2,2,3,'Escudo Reforçado nível 8','Um Reinforced Shield (Categoria de escudos reforçados, existem apenas 80 Reinforced Shield)',50,40,8,0),
(440,9,3,2,2,3,'Escudo Reforçado nível 9','Um Reinforced Shield (Categoria de escudos reforçados, existem apenas 80 Reinforced Shield)',50,40,8,0),
(441,10,3,2,2,3,'Escudo Reforçado nível 10','Um Reinforced Shield (Categoria de escudos reforçados, existem apenas 80 Reinforced Shield)',50,40,8,0),
(442,191,3,1,2,3,'Peruca de alta classe','Parte dos equipamentos de alta classe criados a partir de escamas de golfinho',45,40,1,0),
(443,190,3,2,3,3,'Casaco de alta classe','Parte dos equipamentos de alta classe criados a partir de escamas de golfinho',45,40,2,0),
(444,188,3,3,4,3,'Calças de alta classe','Parte dos equipamentos de alta classe criados a partir de escamas de golfinho',45,40,3,0),
(445,189,3,4,5,3,'Botas de alta classe','Parte dos equipamentos de alta classe criados a partir de escamas de golfinho',45,40,4,0),
(446,180,3,5,6,3,'Luvas de alta classe','Parte dos equipamentos de alta classe criados a partir de escamas de golfinho',45,40,5,0),
(447,224,3,6,7,3,'Capa de alta classe','Parte dos equipamentos de alta classe criados a partir de escamas de golfinho',45,40,6,0),
(448,146,3,1,2,3,'Capacete divertido','Parte dos equipamentos divertidos',40,40,1,0),
(449,183,3,2,3,3,'Casaco divertido','Parte dos equipamentos divertidos',40,40,2,0),
(450,184,3,3,4,3,'Calças divertido','Parte dos equipamentos divertidos',40,40,3,0),
(451,194,3,4,5,3,'Botas divertidas','Parte dos equipamentos divertidos',40,40,4,0),
(452,185,3,5,6,3,'Luvas divertidas','Parte dos equipamentos divertidos',40,40,5,0),
(453,193,3,6,7,3,'Capa divertida','Parte dos equipamentos divertidos',40,40,6,0),
(454,207,3,1,2,3,'Chapéu catavento','Parte dos equipamentos catavento',50,40,1,0),
(455,206,3,2,3,3,'Casaco catavento','Parte dos equipamentos catavento',50,40,2,0),
(456,186,3,3,4,3,'Calças catavento','Parte dos equipamentos catavento',50,40,3,0),
(457,208,3,4,5,3,'Botas catavento','Parte dos equipamentos catavento',50,40,4,0),
(458,227,3,5,6,3,'Luvas catavento','Parte dos equipamentos catavento',50,40,5,0),
(459,219,3,6,7,3,'Capa catavento','Parte dos equipamentos catavento',50,40,6,0),
(460,378,3,1,2,2,'Capacete de Batalha','Capacete de alto nível conseguido como prêmio pelos lutadores do Coliseu',50,100,1,0),
(461,379,3,1,2,3,'Capacete do Campeão','Capacete de alto nível conseguido como prêmio pelos lutadores do Coliseu',50,40,1,0),
(462,376,3,2,3,2,'Armadura de Batalha','Armadura de alto nível conseguida como prêmio pelos lutadores do Coliseu',50,100,2,0),
(463,377,3,2,3,3,'Armadura do Campeão','Armadura de alto nível conseguida como prêmio pelos lutadores do Coliseu',50,40,2,0),
(464,384,3,3,4,2,'Calças de Batalha','Calças de alto nível conseguida como prêmio pelos lutadores do Coliseu',50,100,3,0),
(465,385,3,3,4,3,'Calças do Campeão','Calças de alto nível conseguida como prêmio pelos lutadores do Coliseu',50,40,3,0),
(466,386,3,4,5,2,'Botas de Batalha','Botas de alto nível conseguida como prêmio pelos lutadores do Coliseu',50,100,4,0),
(467,387,3,4,5,3,'Botas do Campeão','Botas de alto nível conseguida como prêmio pelos lutadores do Coliseu',50,40,4,0),
(468,388,3,5,6,2,'Luvas de Batalha','Luvas de alto nível conseguida como prêmio pelos lutadores do Coliseu',50,100,5,0),
(469,389,3,5,6,3,'Luvas do Campeão','Luvas de alto nível conseguida como prêmio pelos lutadores do Coliseu',50,40,5,0),
(470,390,3,6,7,2,'Capa de Batalha','Capa de alto nível conseguida como prêmio pelos lutadores do Coliseu',50,100,6,0),
(471,391,3,6,7,3,'Capa do Campeão','Capa de alto nível conseguida como prêmio pelos lutadores do Coliseu',50,40,6,0),
(472,382,1,1,3,2,'Espada de Batalha','Espada de alto nível conseguida como prêmio pelos lutadores do Coliseu',50,100,9,2),
(473,383,1,1,3,3,'Espada do Campeão','Espada de alto nível conseguida como prêmio pelos lutadores do Coliseu',50,40,9,2),
(474,169,1,1,1,2,'Katana de Batalha','Katana de alto nível conseguida como prêmio pelos lutadores do Coliseu',50,100,9,1),
(475,170,1,1,1,3,'Katana do Campeão','Katana de alto nível conseguida como prêmio pelos lutadores do Coliseu',50,40,9,1),
(476,43,1,1,5,2,'Pistola de Batalha','Pistola de alto nível conseguida como prêmio pelos lutadores do Coliseu',50,100,9,3),
(477,42,1,1,5,3,'Pistola do Campeão','Pistola de alto nível conseguida como prêmio pelos lutadores do Coliseu',50,40,9,3),
(478,44,1,1,6,3,'Pistola previsível','Essa arma dispara uma bala ao puxar seu gatilho, apenas quando está carregada!',50,40,7,3),
(479,44,1,1,6,4,'Pistola de certeza imprevisível','Quando o usuário atacar, ele poderá causar dano ao alvo.',50,50,7,3),
(480,45,1,1,6,5,'Pistola de cowboy','Sempre que o usuário dessa arma acerta um tiro no alvo, ele dispara mais dois tiros par cima apenas por divesão!!',50,60,7,3),
(481,44,1,1,6,6,'Pistola do menosprezo','Essa arma gera no usuário um forte senso de superioridade, querendo menosprezar qualquer um que cruze seu caminho.',50,70,7,3),
(482,41,1,1,6,3,'Arma do destino certo','Essa arma concede ao usuário a capacidade de aceitar o fato de que algum dia ele irá morrer.',50,40,8,3),
(483,41,1,1,6,4,'Pistola da precisão','O usuário desta arma só erra um tiro quando o alvo esquiva.',50,50,8,3),
(484,43,1,1,6,5,'Pistola da sonoplastia inadequada','Essa arma emite um som de uma espada cortando toda vez que dá um tiro.',50,60,8,3),
(485,43,1,1,6,6,'Pistola misteriosa','Jamais alguém conseguiu ler qual era a verdadeira descrição dessa arma, isso aqui é só embromação mesmo.',50,70,8,3),
(486,46,1,1,5,3,'Arma da precisão duvidosa','Essa arma faz o usuário ter dúvidas se acertou o ultmo ataque.',50,40,10,3),
(487,50,1,1,5,4,'Arma do atirador de elite','Essa arma permite o usuário atirar em a necessidade de mirar. Ao ser utilizada, todos em volta o elegiam e o parabenizam pelo feito.',50,50,10,3),
(488,58,1,1,5,5,'Arma de fogo da precisão absoluta','Essa arma faz o usuário pensar que teve êxito em todos os ataques que o alvo esquivou, sem exceção!!',50,60,10,3),
(489,51,1,1,5,6,'Arma da arrogancia ilimitada','Essa arma é tão forte que causa um forte senso de superioridade no usuário, querendo isultar qualquer um que lhe direcione o olhar.',50,70,10,3),
(490,170,1,1,1,3,'Katana fatiadora de pudim','Qualquer um que essa arma acerte, receberá dano.',50,40,9,1),
(491,237,1,1,1,4,'Katana da sonoplastia inadequada','Essa Katana emite o som de um tiro toda vez que fatia alguma coisa.',50,50,9,1),
(492,244,1,1,1,5,'Katana estremamente afiada','Quando equipada, essa katana concede ao usuário um vontade tremenda de cortar melancias ao meio.',50,60,9,1),
(493,248,1,1,1,6,'Lâmina da Mortalidade','Uma espada longa que, quando tirada da bainha, força o usuário a contemplar a própria mortalidade.',50,70,9,1),
(494,220,1,1,1,3,'Lâmina desafiada','Essa lâmina perde o fio mais rápido que o usuário consegue afiar.',50,40,10,1),
(495,244,1,1,1,4,'Katana da destino inevitável','Essa espada concede ao usuário a capacidade de aceitar o fato de que algum dia ele irá morrer.',50,50,10,1),
(496,382,1,1,1,5,'Espada anti-magia','Essa espada provavelmente teria algum efeito mágico muito poderoso se não fosse por toda a anti-magia dentro dela.',50,60,10,1),
(497,340,1,1,2,3,'Machado da inversão de dominancia','Esse machado, quando equipado, inverte a mão dominante do usuário.',50,40,7,2),
(498,354,1,1,2,4,'Garras afiadíssimas','Os alvos dos ataques dessa arma geralmente gritam de dor antes mesmo de o ataque acerta-lo.',50,50,7,2),
(499,349,1,1,2,5,'Gancho negro','Esse gancho deixa o usuário 5 vezes mais temido por pessoas que tem medo de gancho.',50,60,7,2),
(500,161,1,1,2,6,'Gancho dourado','Esse gancho tem chance aumentada de se prender nos piores lugares...',50,70,7,2),
(501,31,1,1,2,3,'Machado da certeza','Quando esse machado acerta o alvo, este certamente receberá dano a menos que ele esquive.',50,40,8,2),
(502,354,1,1,2,4,'Garras da fúria incontrolável','Essa arma faz o usuário ser tomado por uma fúria incontrolável por seus inimigos, tendo a vontade de atacá-los imediatamente, até mesmo causando dano a eles.',50,50,8,2),
(503,349,1,1,2,5,'Gancho da elegancia inigualável','Essa arma aplica no usuário uma vontade incontrolável de fazer uma pose magnífica toda vez que atinge um inimigo.',50,60,8,2),
(504,161,1,1,2,6,'Gancho anti-magia','Esse gancho provavelmente teria algum efeito mágico muito poderoso se não fosse por toda a anti-magia dentro dele.',50,70,8,2),
(505,16,1,2,2,3,'Escudo bloqueante','Esse escudo tem a chance de bloquear um ataque igual a chance de bloqueio do usuário.',50,40,8,0),
(506,57,1,2,2,4,'Escudo da ignoração','Esse escudo dá o poder do usuário permanece invisível enquanto não estiver sendo observado.',50,50,8,0),
(507,380,1,2,2,5,'Escudo muralha','O portador desse escudo tem a necessidade de gritar "SHIELD WAAAALL!!" toda vez que bloqueia um ataque.',50,60,8,0),
(508,7,1,2,2,6,'Escudo da certeza duvidosa','Esse escudo faz o usuário ter dúvidas se bloqueou o ultmo ataque, apesar de ter certeza que bloqueou... ou será o contrário?',50,70,8,0),
(509,32,1,1,3,3,'Machado do ataque certo','Esse machado não impede que o usuário ataque.',50,40,10,2),
(510,29,1,1,3,4,'Machado duplo da escolhido','O portador desse machado tem a necessidade de gritar "VOCÊ NÂO ESTÁ PREPARADO!!" toda vez que desfere um ataque.',50,50,10,2),
(511,162,1,1,3,5,'Tacape aterrorizante','Esse tacape, quando utilizado em combate, emite uma melodia faz o usuário ser tomado por uma sensação de terror. Ao terminar a melodia, a sensação de terror passa, porém um suave vento começa a soprar do leste…',50,60,10,2),
(512,366,1,1,3,6,'Martelo FILHO DA P***','Essa marreta, ao ser usada em um ataque, possui uma chance de 25% de acertar o dedão do usuário.',50,70,10,2),
(513,144,1,1,2,3,'Chapéu do patife descontrolado','Esse chapéu sempre "salta" da cabeça do usuário quando este está pra receer um golpe.',50,40,1,0),
(514,142,1,1,2,4,'Elmo da visão além do alcance','Esse elmo é capaz de ver tudo, mas se ele irá permitir que o usuário veja tudo isso também, ai depende dele.',50,50,1,0),
(515,147,1,1,2,5,'Elmo da exaustão','Esse elmo abafa totalmente a voz do usuário. Sério, ninguém conseguirá entender...',50,60,1,0),
(516,145,1,1,2,6,'Elmo do volume intermitente','Esse elmo que torna o usuário incapaz de controlar o volume da própria voz.',50,70,1,0),
(517,175,1,2,3,3,'Vestes da dúvida cruel','Branco e dourado ou preto e azul??',50,40,2,0),
(518,210,1,2,3,4,'Camisa da indecisão','Essa camisa faz o usuário querer tirá-la quando coloca, mas querer colocá-la quando tira.',50,50,2,0),
(519,206,1,2,3,5,'Camisa de Schrödinger','O usuário, quando não está sendo observado de nenhuma forma, está tanto vivo quanto morto. Quando observado, o usuário imediatamente se torna vivo ou morto, com uma chance de 50% para cada.',50,60,2,0),
(520,195,1,2,3,6,'Armadura da invisibilidade convincente','Essa armadura faz o usuário acreditar que está invisível, apesar de todos as evidência apontar o contrário.',50,70,2,0),
(521,171,1,3,4,3,'Calça da Tímidez vergonhosa','Essa calça que desaparece quando diretamente observada.',50,40,3,0),
(522,184,1,3,4,4,'Calça da velocidade','Essa calça dá a capacidade de o usuário dê cada passo com a metade da distância no na metade do tempo.',50,50,3,0),
(523,226,1,3,4,5,'Calça da inteligência','Essa calça faz o usuário aparentar ser mais inteligente do que é, mas só aparentar mesmo.',50,60,3,0),
(524,384,1,3,4,6,'Calça do linguajar primitivo','Essa calça faz quem estiver a equipado capaz de falar em terceira pessoa.',50,70,3,0),
(525,194,1,4,5,3,'Croques','Não importa o que digam, elas são muito confortaveis!!',50,40,4,0),
(526,230,1,4,5,4,'Botas ilusórias','Essas botas, quando equipadas, fazem parecer que o usuário está andando para trás quando anda para frente.',50,50,4,0),
(527,131,1,4,5,5,'Sapatilhas do salto inquietante','Essas botas permitem o usuário realizar saltos magníficos, porém o usuário é incapaz de andar ou correr, apenas pular.',50,60,4,0),
(528,386,1,4,5,6,'Botas do passo largo','Essas botas permitem que o usuário dê cada passo com o dobro da distância no dobro do tempo.',50,70,4,0),
(529,73,1,5,6,3,'Luvas do espirro','Essa luva faz o usuário ter aquela sensação que está prestes a espirrar, mas o espirro nunca sai.',50,40,5,0),
(530,180,1,5,6,4,'Luvas de crochê','Essa luva feita em crochê, enquanto equipada, proporciona ao usuário uma imensa saudade de sua Avó.',50,50,5,0),
(531,72,1,5,6,5,'Luvas da sorte extrema','A luva é muito sortuda, o usuário não!',50,60,5,0),
(532,388,1,5,6,6,'Luvas da Fúria','Essa luva faz o usuário ser tomado por uma fúria incontrolável durante combate. Essa luva não produz nenhum efeito mecânico.',50,70,5,0),
(533,156,1,6,7,3,'Capa da invisibilidade perfeita','Quando equipada, essa capa fica invisível. Não o usuário, só a capa.',50,40,6,0),
(534,153,1,6,7,4,'Capa da entrada triunfal','Essa capa concede ao usuário uma vontade imensa de fazer uma pose magnífica toda vez que entra em batalha ou é observado.',50,50,6,0),
(535,159,1,6,7,5,'Capa de se achar o foda','Essa capa balança ao vento, mesmo se não houver vento.',50,60,6,0),
(536,390,1,6,7,6,'Capa do poder insuparável','Essa capa libera uma aura mágica extremamente forte, porém é impossível determinar sua utilidade.',50,70,6,0)
ON DUPLICATE KEY UPDATE `img`=VALUES(`img`), `cat_dano`=VALUES(`cat_dano`), `b_1`=VALUES(`b_1`), `b_2`=VALUES(`b_2`), `categoria`=VALUES(`categoria`), `nome`=VALUES(`nome`), `descricao`=VALUES(`descricao`), `lvl`=VALUES(`lvl`), `treino_max`=VALUES(`treino_max`), `slot`=VALUES(`slot`), `requisito`=VALUES(`requisito`);

-- 3. tb_item_reagents: 185 reagents (Data/reagents.json).
-- Correcao: o dump oficial inseriu sem cod_reagent e os ids ficaram
-- deslocados apos os buracos do catalogo; remove ids fora do catalogo.
DELETE FROM `tb_item_reagents` WHERE `cod_reagent` NOT IN (1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,109,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,172,173,174,175,176,177,178,179,180,181,182,183,184,185,187,188,189,190,191,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,208);
INSERT INTO `tb_item_reagents` (`cod_reagent`,`img`,`nome`,`descricao`,`mergulho`,`zona`,`mining`,`madeira`,`preco`,`method`,`img_format`) VALUES
(1,76,'Diamante bruto','',3,0,3,0,500000,NULL,'jpg'),
(2,83,'Diamante lapidado','',0,0,0,0,10000,NULL,'jpg'),
(3,77,'Esmeralda bruta','',2,0,2,0,200000,NULL,'jpg'),
(4,84,'Esmeralda lapidada','',0,0,0,0,10000,NULL,'jpg'),
(5,78,'Safira bruta','',3,0,3,0,300000,NULL,'jpg'),
(6,85,'Safira lapidada','',0,0,0,0,10000,NULL,'jpg'),
(7,79,'Aquamarine bruta','',1,0,1,0,50000,NULL,'jpg'),
(8,86,'Aquamarine lapidada','',0,0,0,0,10000,NULL,'jpg'),
(9,80,'Topázio bruto','',2,0,2,0,50000,NULL,'jpg'),
(10,87,'Topázio lapidado','',0,0,0,0,10000,NULL,'jpg'),
(11,81,'Ametista bruta','',1,0,1,0,50000,NULL,'jpg'),
(12,88,'Ametista lapidada','',0,0,0,0,10000,NULL,'jpg'),
(13,82,'Rubi bruto','',2,0,2,0,100000,NULL,'jpg'),
(14,89,'Rubi lapidado','',0,0,0,0,10000,NULL,'jpg'),
(15,325,'Osso quebrado','',1,1,0,0,500,NULL,'png'),
(16,266,'Osso envelhecido','',1,0,0,0,1000,NULL,'png'),
(17,253,'Osso seco','',0,0,0,0,10000,NULL,'png'),
(18,267,'Osso','',0,0,0,0,10000,NULL,'png'),
(19,268,'Osso de ótima qualidade','',0,0,0,0,10000,NULL,'png'),
(20,254,'Presa','',1,1,0,0,10000,NULL,'png'),
(21,262,'Presa amarela','',0,0,0,0,10000,NULL,'png'),
(22,263,'Presa vermelha','',0,0,0,0,10000,NULL,'png'),
(23,264,'Presa azul','',0,0,0,0,10000,NULL,'png'),
(24,265,'Presa verde','',0,0,0,0,10000,NULL,'png'),
(25,274,'Couro branco','',0,7,0,0,10000,NULL,'png'),
(26,275,'Couro preto','',0,8,0,0,10000,NULL,'png'),
(27,271,'Couro azul','',0,2,0,0,10000,NULL,'png'),
(28,272,'Couro vermelho','',0,3,0,0,10000,NULL,'png'),
(29,255,'Couro marrom','',0,4,0,0,10000,NULL,'png'),
(30,256,'Escama azul','',0,0,0,0,10000,NULL,'png'),
(31,305,'Escama amarela','',0,0,0,0,10000,NULL,'png'),
(32,306,'Escama verde','',0,0,0,0,10000,NULL,'png'),
(33,309,'Escama branca','',0,0,0,0,10000,NULL,'png'),
(34,310,'Escama preta','',0,0,0,0,10000,NULL,'png'),
(35,326,'Novelo de algodão branco','',0,0,0,0,10000,NULL,'png'),
(36,303,'Tecido de algodão branco','',0,0,0,0,10000,NULL,'png'),
(37,327,'Novelo de algodão preto','',0,0,0,0,10000,NULL,'png'),
(38,304,'Tecido de algodão preto','',0,0,0,0,10000,NULL,'png'),
(39,328,'Novelo de algodão azul claro','',0,0,0,0,10000,NULL,'png'),
(40,298,'Tecido de algodão azul claro','',0,0,0,0,10000,NULL,'png'),
(41,329,'Novelo de algodão verde','',0,0,0,0,10000,NULL,'png'),
(42,261,'Tecido de algodão verde','',0,0,0,0,10000,NULL,'png'),
(43,330,'Novelo de algodão amarelo','',0,0,0,0,10000,NULL,'png'),
(44,299,'Tecido de algodão amarelo','',0,0,0,0,10000,NULL,'png'),
(45,331,'Novelo de algodão vermelho','',0,0,0,0,10000,NULL,'png'),
(46,300,'Tecido de algodão vermelho','',0,0,0,0,10000,NULL,'png'),
(47,332,'Novelo de algodão azul escuro','',0,0,0,0,10000,NULL,'png'),
(48,301,'Tecido de algodão azul escuro','',0,0,0,0,10000,NULL,'png'),
(49,333,'Novelo de algodão rosa','',0,0,0,0,10000,NULL,'png'),
(50,302,'Tecido de algodão rosa','',0,0,0,0,10000,NULL,'png'),
(51,334,'Ferro','',1,0,1,0,10000,NULL,'png'),
(52,258,'Lingote de ferro','',0,0,0,0,10000,NULL,'png'),
(53,278,'Lingote concentrado de ferro','',0,0,0,0,10000,NULL,'png'),
(54,277,'Lingote de Aço','',0,0,0,0,10000,NULL,'png'),
(55,280,'Lingote concentrado de aço','',0,0,0,0,10000,NULL,'png'),
(56,335,'Ouro','',0,0,0,0,100000,NULL,'png'),
(57,276,'Lingote de ouro','',0,0,0,0,100000,NULL,'png'),
(58,279,'Lingote concentrado de ouro','',0,0,0,0,500000,NULL,'png'),
(59,337,'Cobre','',1,0,1,0,10000,NULL,'png'),
(60,281,'Lingote de cobre','',0,0,0,0,10000,NULL,'png'),
(61,286,'Lingote concentrado de cobre','',0,0,0,0,10000,NULL,'png'),
(62,338,'Estanho','',1,0,1,0,10000,NULL,'png'),
(63,277,'Lingote de estanho','',0,0,0,0,10000,NULL,'png'),
(64,280,'Lingote concentrado de estanho','',0,0,0,0,10000,NULL,'png'),
(65,282,'Lingote de bronze','',0,0,0,0,10000,NULL,'png'),
(66,287,'Lingote concentrado de bronze','',0,0,0,0,10000,NULL,'png'),
(67,336,'Prata','',1,0,0,0,10000,NULL,'png'),
(68,285,'Lingote de prata','',0,0,0,0,10000,NULL,'png'),
(69,288,'Lingote concentrado de prata','',0,0,0,0,10000,NULL,'png'),
(70,339,'Chumbo','',1,0,1,0,10000,NULL,'png'),
(71,284,'Lingote de chumbo','',0,0,0,0,10000,NULL,'png'),
(72,289,'Lingote concentrado de chumbo','',0,0,0,0,10000,NULL,'png'),
(73,283,'Mercúrio','',0,0,0,0,10000,NULL,'png'),
(74,257,'Vidro','',0,0,0,0,10000,NULL,'png'),
(75,296,'Tronco de madeira verde','',1,0,0,1,10000,NULL,'png'),
(76,294,'Tábua de madeira verde','',1,0,0,0,10000,NULL,'png'),
(77,292,'Bloco de tábuas de madeira verde','',0,0,0,0,10000,NULL,'png'),
(78,297,'Tronco de madeira','',1,0,0,1,10000,NULL,'png'),
(79,293,'Tábua de madeira','',1,0,0,0,10000,NULL,'png'),
(80,291,'Bloco de tábuas de madeira','',0,0,0,0,10000,NULL,'png'),
(81,295,'Tronco de madeira velha','',1,0,0,1,10000,NULL,'png'),
(82,260,'Tábua de madeira velha','',1,0,0,0,10000,NULL,'png'),
(83,290,'Bloco de tábuas de madeira velha','',0,0,0,0,10000,NULL,'png'),
(84,367,'Receita: Lingotes','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> 5 metais do mesmo tipo<br><br>\r\n<b>Resultado:</b> 1 lingote do metal usado<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',1,1,0,0,100,NULL,'png'),
(85,367,'Receita: Espada comum nivel 1 a 10','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Ferro, quantidade: 5<br>\r\n<b>Espaço 2:</b> Tronco de madeira verde, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 espada comum de nível aleatório (do nível 1 ao 10)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',1,1,0,0,100,NULL,'png'),
(86,367,'Receita: Pistola comum nivel 1 a 10','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Tronco de madeira verde, quantidade: 5<br>\r\n<b>Espaço 2:</b> Ferro, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 Pistola comum de nível aleatório (do nível 1 ao 10)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',1,1,0,0,100,NULL,'png'),
(87,367,'Receita: Arma comum nivel 1 a 10','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Ferro, quantidade: 5<br>\r\n<b>Espaço 5:</b> Tronco de madeira verde, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 Arma comun de nível aletório (do nível 1 ao 10)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',1,1,0,0,100,NULL,'png'),
(88,367,'Receita: Tecidos de algodão','<b>Tipo:</b> Artesanato<br><br>\r\n<b>Espaço 1:</b> Novelo de algodão, quantidade: 5<br><br>\r\n<b>Resultado:</b> 1 tecido de algodão da cor dos novelos usados<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',1,1,0,0,100,NULL,'png'),
(89,367,'Receita: Espada comum nível 11 ao 20','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Lingote de Ferro, quantidade: 5<br>\r\n<b>Espaço 2:</b> Tábua de madeira verde, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 espada comum de nível aleatório (do nível 11 ao 20)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',1,1,0,0,100,NULL,'png'),
(90,367,'Receita: Pistola comum nível 11 ao 20','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Tábua de madeira verde, quantidade: 5<br>\r\n<b>Espaço 2:</b> Lingote de ferro, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 Pistola comum de nível aleatório (do nível 11 ao 20)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',1,1,0,0,100,NULL,'png'),
(91,367,'Receita: Arma comum nível 11 ao 20','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Lingote de ferro, quantidade: 5<br>\r\n<b>Espaço 5:</b> Tábua de madeira verde, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 Arma comum de nível aleatório (do nível 11 ao 20)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',1,1,0,0,100,NULL,'png'),
(92,367,'Receita: Tábua de madeira','<b>Tipo:</b> Carpintaria<br><br>\r\n<b>Espaço 1:</b> 5 troncos de madeira do mesmo tipo<br><br>\r\n<b>Resultado:</b> 1 tábua de madeira do tipo usado<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',1,1,0,0,100,NULL,'png'),
(93,372,'Receita: Wazamono níve 1 ao 5','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Essa receita<br>\r\n<b>Espaço 2:</b> Ferro, quantidade: 5<br>\r\n<b>Espaço 3:</b> Tronco de madeira verde, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 Wazamono de nível aleatório (do nível 1 ao 5)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',0,0,0,0,10000,NULL,'png'),
(94,372,'Receita:  Enhanced Weapon níve 1 ao 5','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Essa receita<br>\r\n<b>Espaço 2:</b> Ferro, quantidade: 5<br>\r\n<b>Espaço 5:</b> Tronco de madeira verde, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 Enhanced Weapon de nível aleatório (do nível 1 ao 5)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',0,0,0,0,10000,NULL,'png'),
(95,372,'Receita:  Calibrated Weapon níve 1 ao 5','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Essa receita<br>\r\n<b>Espaço 2:</b> Tronco de madeira verde, quantidade: 5<br>\r\n<b>Espaço 3:</b> Ferro, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 Calibrated Weapon de nível aleatório (do nível 1 ao 5)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',0,0,0,0,10000,NULL,'png'),
(96,372,'Receita:  Reinforced Shield níve 1 ao 5','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Essa receita<br>\r\n<b>Espaço 2:</b> Tronco de madeira verde, quantidade: 8<br>\r\n<b>Espaço 3:</b> Ferro, quantidade: 2\r\n<br><br>\r\n<b>Resultado:</b> 1 Reinforced Shield de nível aleatório (do nível 1 ao 5)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',0,0,0,0,10000,NULL,'png'),
(97,372,'Receita:  Equipamentos de alta classe','<b>Tipo:</b> Artesanato<br><br>\r\n<b>Espaço 1:</b> Essa receita<br>\r\n<b>Espaço 2:</b> Novelo de algodão branco, quantidade: 5<br>\r\n<b>Espaço 3:</b> Presa, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 item aleatório da categoria de equipamentos de alta classe <br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',0,0,0,0,10000,NULL,'png'),
(98,372,'Receita: Wazamono níve 4 ao 8','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Essa receita<br>\r\n<b>Espaço 2:</b> Ferro, quantidade: 5<br>\r\n<b>Espaço 3:</b> Tábua de madeira verde, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 Wazamono de nível aleatório (do nível 4 ao 8)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',0,0,0,0,10000,NULL,'png'),
(99,372,'Receita:  Enhanced Weapon níve 4 ao 8','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Essa receita<br>\r\n<b>Espaço 2:</b> Ferro, quantidade: 5<br>\r\n<b>Espaço 5:</b> Tábua de madeira verde, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 Enhanced Weapon de nível aleatório (do nível 4 ao 8)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',0,0,0,0,10000,NULL,'png'),
(100,372,'Receita:  Calibrated Weapon níve 4 ao 8','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Essa receita<br>\r\n<b>Espaço 2:</b> Tábua de madeira verde, quantidade: 5<br>\r\n<b>Espaço 3:</b> Ferro, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 Calibrated Weapon de nível aleatório (do nível 4 ao 8)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',0,0,0,0,10000,NULL,'png'),
(101,372,'Receita:  Reinforced Shield níve 4 ao 8','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Essa receita<br>\r\n<b>Espaço 2:</b> Tábua de madeira verde, quantidade: 8<br>\r\n<b>Espaço 3:</b> Ferro, quantidade: 2\r\n<br><br>\r\n<b>Resultado:</b> 1 Reinforced Shield de nível aleatório (do nível 4 ao 8)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',0,0,0,0,10000,NULL,'png'),
(102,372,'Receita:  Equipamentos divertidos','<b>Tipo:</b> Artesanato<br><br>\r\n<b>Espaço 1:</b> Essa receita<br>\r\n<b>Espaço 2:</b> Tecido de algodão branco, quantidade: 5<br>\r\n<b>Espaço 3:</b> Presa, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 item aleatório da categoria de equipamentos divertidos<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',0,0,0,0,10000,NULL,'png'),
(103,372,'Receita: Wazamono níve 6 ao 10','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Essa receita<br>\r\n<b>Espaço 2:</b> Ferro, quantidade: 5<br>\r\n<b>Espaço 3:</b> Tábua de madeira verde, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 Wazamono de nível aleatório (do nível 6 ao 10)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',0,0,0,0,10000,NULL,'png'),
(104,372,'Receita:  Enhanced Weapon níve 6 ao 10','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Essa receita<br>\r\n<b>Espaço 2:</b> Ferro, quantidade: 5<br>\r\n<b>Espaço 5:</b> Tábua de madeira verde, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 Enhanced Weapon de nível aleatório (do nível 6 ao 10)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',0,0,0,0,10000,NULL,'png'),
(105,372,'Receita:  Calibrated Weapon níve 6 ao 10','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Essa receita<br>\r\n<b>Espaço 2:</b> Tábua de madeira verde, quantidade: 5<br>\r\n<b>Espaço 3:</b> Ferro, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 Calibrated Weapon de nível aleatório (do nível 6 ao 10)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',0,0,0,0,10000,NULL,'png'),
(106,372,'Receita:  Reinforced Shield níve 6 ao 10','<b>Tipo:</b> Forja<br><br>\r\n<b>Espaço 1:</b> Essa receita<br>\r\n<b>Espaço 2:</b> Tábua de madeira verde, quantidade: 8<br>\r\n<b>Espaço 3:</b> Ferro, quantidade: 2\r\n<br><br>\r\n<b>Resultado:</b> 1 Reinforced Shield de nível aleatório (do nível 6 ao 10)<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',0,0,0,0,10000,NULL,'png'),
(107,372,'Receita:  Equipamentos catavento','<b>Tipo:</b> Artesanato<br><br>\r\n<b>Espaço 1:</b> Essa receita<br>\r\n<b>Espaço 2:</b> Tecido de algodão branco, quantidade: 5<br>\r\n<b>Espaço 3:</b> Presa, quantidade: 5\r\n<br><br>\r\n<b>Resultado:</b> 1 item aleatório da categoria de equipamentos catavento<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',0,0,0,0,10000,NULL,'png'),
(109,372,'Receita: Jóia lapidada','<b>Tipo:</b> Artesanato<br><br>\n<b>Espaço 1:</b> Jóia bruta, quantidade: 3<br>\n<br><br>\n<b>Resultado:</b> 1 jóia lapidada (depende do nível do artesão)<br><br>\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',1,1,0,0,100,NULL,'png'),
(120,95,'Baú de equipamentos da 1º Batalha pelos Grandes Poderes','Recompensa pela primeira batalha dos grandes poderes. Contem um equipamento aleatório',0,0,0,0,50000,'abre_bau_equipamentos_grandes_poderes','jpg'),
(121,69,'Akuma no Mi Aleatória','Revela uma Akuma no Mi ainda desconhecida',0,0,0,0,50000,'akuma_aleatoria','jpg'),
(122,94,'Pacote de joias da 1º Batalha pelos grandes poderes','Recompensa pela primeira Batalha pelos Grandes Poderes. Contem uma quantidade aleatória de 7 tipo de joias brutas diferentes.',0,0,0,0,50000,'abre_pacote_joias_grandes_poderes','jpg'),
(123,94,'Pacote do iniciante nível 5','Um pacote de recompensa que irão te ajudar em sua jornada. Só pode ser aberdo quando o capitão alcançar o nível 5',0,0,0,0,1000,'abre_pacote_iniciante_5','jpg'),
(124,95,'Pacote do iniciante nível 10','Um pacote de recompensa que irão te ajudar em sua jornada. Só pode ser aberdo quando o capitão alcançar o nível 10',0,0,0,0,1000,'abre_pacote_iniciante_10','jpg'),
(125,95,'Pacote do iniciante nível 15','Um pacote de recompensa que irão te ajudar em sua jornada. Só pode ser aberdo quando o capitão alcançar o nível 15',0,0,0,0,1000,'abre_pacote_iniciante_15','jpg'),
(126,96,'Pacote do iniciante nível 20','Um pacote de recompensa que irão te ajudar em sua jornada. Só pode ser aberdo quando o capitão alcançar o nível 20',0,0,0,0,1000,'abre_pacote_iniciante_20','jpg'),
(127,96,'Pacote do iniciante nível 25','Um pacote de recompensa que irão te ajudar em sua jornada. Só pode ser aberdo quando o capitão alcançar o nível 25',0,0,0,0,1000,'abre_pacote_iniciante_25','jpg'),
(128,97,'Pacote do iniciante nível 30','Um pacote de recompensa que irão te ajudar em sua jornada. Só pode ser aberdo quando o capitão alcançar o nível 30',0,0,0,0,1000,'abre_pacote_iniciante_30','jpg'),
(129,97,'Pacote do iniciante nível 35','Um pacote de recompensa que irão te ajudar em sua jornada. Só pode ser aberdo quando o capitão alcançar o nível 35',0,0,0,0,1000,'abre_pacote_iniciante_35','jpg'),
(130,98,'Pacote do iniciante nível 40','Um pacote de recompensa que irão te ajudar em sua jornada. Só pode ser aberdo quando o capitão alcançar o nível 40',0,0,0,0,1000,'abre_pacote_iniciante_40','jpg'),
(131,98,'Pacote do iniciante nível 45','Um pacote de recompensa que irão te ajudar em sua jornada. Só pode ser aberdo quando o capitão alcançar o nível 45',0,0,0,0,1000,'abre_pacote_iniciante_45','jpg'),
(132,99,'Pacote do iniciante nível 50','Um pacote de recompensa que irão te ajudar em sua jornada. Só pode ser aberdo quando o capitão alcançar o nível 50',0,0,0,0,1000,'abre_pacote_iniciante_50','jpg'),
(133,325,'Mensagem na garrafa','Uma garrafa com uma mensagem dentro',0,0,0,0,5000,'abre_mensagem_garrafa','jpg'),
(134,99,'Baú do tesouro','Um baú escondido a muito tempo atrás. Deve ter um belo tesouro dentro!',0,0,0,0,50000,'abre_bau_tesouro','jpg'),
(135,327,'Instruções de combate','Permite adicionar a animação "Golpe de fogo" em uma habilidade da tripulação.<br/>Ao usar este item veja os recursos disponíveis nas habilidades da tripulação.',0,0,0,0,50000,'obter_animacao_skill,Golpe de fogo','jpg'),
(144,94,'Carga Roubada','Pode ser vendida para o governador de alguma ilha em troca de recompensas.',0,0,0,0,50000,NULL,'jpg'),
(145,328,'Pedaço de mapa rasgado','Este mapa foi encontrado dentro do Moby Dick. Junte 4 pedaços para formar um mapa do tesouro',0,0,0,0,50000,'juntar_pedaco_mapa_moby_dick','jpg'),
(146,99,'Baú do tesouro Especial','Um baú ornamentado bastante especial. Com certeza tem um belo tesouro dentro!',0,0,0,0,50000,'abre_bau_tesouro_especial','jpg'),
(147,99,'Baú do tesouro Excepcional','Um baú ornamentado bastante especial. Com certeza tem um grande tesouro dentro!',0,0,0,0,50000,'abre_bau_tesouro_excepcional','jpg'),
(148,325,'Pedido de ajuda','Uma mensagem enviada em uma garrafa, parece ter um pedido de ajuda dentro. Clique em Usar para abrir a mensagem.',0,0,0,0,50000,'abre_pedido_ajuda','jpg'),
(149,22,'Pedido de ajuda','Você se encontrou com um senhor de idade avançada, ele parece ganhar a vida como mercador e agora está com problemas. Ele está pedindo sua ajuda para conseguir alguns materiais e consertar seu navio. Ele disse que foi atacado por piratas enquanto levava cargas especiais para uma ilha próxima. Se estiver disposto a ajudar, clique em Usar para receber a lista de itens necessários.',0,0,0,0,50000,'inicia_missao_pedido_ajuda','png'),
(150,96,'Material para reparar navios','Quando conseguir os 4 materiais, clique em Usar para receber o próximo passo',0,0,0,0,50000,'finaliza_missao_pedido_ajuda','jpg'),
(151,314,'Encolhedor de Navio','Reduz o tamanho do seu navio por 1 hora',0,0,0,0,50000,'encolher_navio,1','jpg'),
(152,334,'Fragmento de Essência Branca','Essência capaz de imbuir equipamentos com grandes poderes. Leve 2 Fragmentos até a forja do navio para obter uma essência maior.',0,0,0,0,10000,NULL,'jpg'),
(153,329,'Essência Branca','Essência capaz de imbuir equipamentos com grandes poderes.',0,0,0,0,20000,NULL,'jpg'),
(154,333,'Fragmento de Essência Verde','Essência capaz de imbuir equipamentos com grandes poderes. Leve 2 Fragmentos até a forja do navio para obter uma essência maior.',0,0,0,0,10000,NULL,'jpg'),
(155,330,'Essência Verde','Essência capaz de imbuir equipamentos com grandes poderes.',0,0,0,0,20000,NULL,'jpg'),
(156,332,'Fragmento de Essência Azul','Essência capaz de imbuir equipamentos com grandes poderes. Leve 2 Fragmentos até a forja do navio para obter uma essência maior.',0,0,0,0,10000,NULL,'jpg'),
(157,331,'Essência Azul','Essência capaz de imbuir equipamentos com grandes poderes.',0,0,0,0,20000,NULL,'jpg'),
(158,335,'Estilhaço de Essência Branca','Essência capaz de imbuir equipamentos com grandes poderes.  Leve 4 Estilhaços até a forja do navio para obter um fragmento de essência.',0,0,0,0,2500,'NULL','jpg'),
(159,337,'Estilhaço de Essência Verde','Essência capaz de imbuir equipamentos com grandes poderes.  Leve 4 Estilhaços até a forja do navio para obter um fragmento de essência.',0,0,0,0,2500,'NULL','jpg'),
(160,336,'Estilhaço de Essência Azul','Essência capaz de imbuir equipamentos com grandes poderes.  Leve 4 Estilhaços até a forja do navio para obter um fragmento de essência.',0,0,0,0,2500,'NULL','jpg'),
(161,99,'Baú de equipamentos Dourados','Recompensa por uma grande conquista. Contem um equipamento Dourado aleatório',0,0,0,0,50000,'abre_bau_equipamento_dourado','jpg'),
(162,98,'Baú de equipamentos Pretos','Recompensa por uma grande conquista. Contem um equipamento Preto aleatório',0,0,0,0,25000,'abre_bau_equipamento_preto','jpg'),
(163,372,'Receita: Revestimento de navio especial','<b>Tipo:</b> Oficina<br><br>\r\n<b>Espaço 1:</b> Essa receita<br>\r\n<b>Espaço 2:</b> Bloco de tábuas de madeira verde x2<br>\r\n<b>Espaço 3:</b> Prata x4<br>\r\n<b>Espaço 4:</b> Escama Preta x10<br>\r\n<b>Espaço 5:</b> Couro Preto x10<br><br>\r\n<b>Resultado:</b> 1 Revestimento de navio especial<br><br>\r\nConsidere a numeração dos espaços começando da esquerda para direita, de cima para baixo',0,0,0,0,10000,NULL,'png'),
(164,310,'Revestimento de navio especial','Use este item para revesitir seu navio e conseguir o acesso à Impel Down.',0,0,0,0,1,'acesso_impel_down','jpg'),
(165,338,'Chave de acesso para o Segundo Nível de Impel Down','Utilize 3 chaves dessas para abrir a porta que leva ao Segundo Nível de Impel Down',0,0,0,0,1000,NULL,'jpg'),
(166,327,'Mensagem suspeita','Utilize este item para inicar a campanha de Impel Down.',0,0,0,0,1,'iniciar_campanha_impel_down','jpg'),
(167,303,'Energético de curta duração','Seus tripulantes que estiverem no nível 50 recebem 10 vezes mais Experiência por 24 horas. Você só pode ter um bônus desse ativo por vez. Esse bônus é acumulativo com outros tipos de bônus de Experiência.',0,0,0,0,100000,'multiplicador_xp,24','jpg'),
(168,304,'Energético de média duração','Seus tripulantes que estiverem no nível 50 recebem 10 vezes mais Experiência por 3 dias. Você só pode ter um bônus desse ativo por vez. Esse bônus é acumulativo com outros tipos de bônus de Experiência.',0,0,0,0,300000,'multiplicador_xp,72','jpg'),
(169,305,'Energético de longa duração','Seus tripulantes que estiverem no nível 50 recebem 10 vezes mais Experiência por uma semana. Você só pode ter um bônus desse ativo por vez. Esse bônus é acumulativo com outros tipos de bônus de Experiência.',0,0,0,0,700000,'multiplicador_xp,168','jpg'),
(172,327,'Instruções de combate','Permite adicionar a animação "Pilar de luz 1" em uma habilidade da tripulação.<br/>Ao usar este item veja os recursos disponíveis nas habilidades da tripulação.',0,0,0,0,10000,'obter_animacao_skill,Pilar de luz 1','jpg'),
(173,327,'Instruções de combate','Permite adicionar a animação "Pilar de luz 2" em uma habilidade da tripulação.<br/>Ao usar este item veja os recursos disponíveis nas habilidades da tripulação.',0,0,0,0,10000,'obter_animacao_skill,Pilar de luz 2','jpg'),
(174,327,'Instruções de combate','Permite adicionar a animação "Neutro 1" em uma habilidade da tripulação.<br/>Ao usar este item veja os recursos disponíveis nas habilidades da tripulação.',0,0,0,0,10000,'obter_animacao_skill,Neutro 1','jpg'),
(175,327,'Instruções de combate','Permite adicionar a animação "Neutro 2" em uma habilidade da tripulação.<br/>Ao usar este item veja os recursos disponíveis nas habilidades da tripulação.',0,0,0,0,10000,'obter_animacao_skill,Neutro 2','jpg'),
(176,327,'Instruções de combate','Permite adicionar a animação "Neutro 3" em uma habilidade da tripulação.<br/>Ao usar este item veja os recursos disponíveis nas habilidades da tripulação.',0,0,0,0,10000,'obter_animacao_skill,Neutro 3','jpg'),
(177,327,'Instruções de combate','Permite adicionar a animação "Luz brilhante" em uma habilidade da tripulação.<br/>Ao usar este item veja os recursos disponíveis nas habilidades da tripulação.',0,0,0,0,10000,'obter_animacao_skill,Luz brilhante','jpg'),
(178,327,'Instruções de combate','Permite adicionar a animação "Bola de luz" em uma habilidade da tripulação.<br/>Ao usar este item veja os recursos disponíveis nas habilidades da tripulação.',0,0,0,0,10000,'obter_animacao_skill,Bola de luz','jpg'),
(179,308,'Sinalizador Newkama','Utilize 3 sinalizadores para revelar a passagem para o nível 5 e meio de Impel Down',0,0,0,0,1000,NULL,'jpg'),
(180,95,'Baú de equipamentos Brancos','Contem um equipamento aleatório',0,0,0,0,10000,'abre_bau_equipamentos_branco','jpg'),
(181,327,'Alerta de fuga do Governo','Esse é momento que o Governo Mundial saberá que Kiritsugu fugiu de Impel Down. Quando usar este item, você irá iniciar um evento acessível por todos os jogadores. Será necessário caçar algumas tripulações piratas extremamente raras no oceano, e os primeiros jogadores que os encontrarem receberão as recompensas.',0,0,0,0,1,'inicia_evento_fuga_kiritsugu','jpg'),
(182,99,'Baú do tesouro de Impel Down','Deve ter um belo tesouro dentro!',0,0,0,0,10000,'abre_bau_tesouro_impel_down','jpg'),
(183,97,'Baú de equipamentos Azuis','Contem um equipamento aleatório',0,0,0,0,10000,'abre_bau_equipamentos_azuis','jpg'),
(184,327,'Carta de Honra ao Mérito','Adquire uma Alcunha supresa aleatória quando usado',0,0,0,0,10000,'abre_bau_alcunha','jpg'),
(185,263,'Passe livre do Estilista','Adquire uma aparência especial de personagem aleatória quando usado ',0,0,0,0,10000,'abre_bau_aparencia','jpg'),
(187,339,'Baú de Batalha','Adquire uma recompensa especial quando usado.',0,0,0,0,1000000,'abre_bau_nivel_batalha','jpg'),
(188,96,'Baú de equipamentos Verdes','Contém um equipamento aleatório',0,0,0,0,1000,'abre_bau_equipamentos_verdes','jpg'),
(189,341,'Bolsa de equipamentos Cinza','Contém um equipamento aleatório',0,0,0,0,1000,'abre_bau_equipamentos_cinza','jpg'),
(190,328,'Armadilha para Piratas','Quando usado, monta uma armadinha que atrai um bando de piratas Ladrões de Tesouro para alguma coordenada dentro do seu campo de visão. ',0,0,0,0,1000,'invoca_nps,8','jpg'),
(191,342,'Bau de recompensas do Coliseu','Contem uma incrível recompensa!',0,0,0,0,1000,'abre_bau_coliseu','jpg'),
(192,327,'Decorativo','Contem uma Borda de personagem',0,0,0,0,10000,'abre_decorativo','jpg'),
(193,343,'Baú PvP de Ouro','Recompensa por vencer uma batalha PvP Casual.',0,0,0,0,1000,'abre_bau_pvp_ouro','jpg'),
(194,344,'Baú PvP de Prata','Recompensa por participar de uma batalha PvP Casual. ',0,0,0,0,1000,'abre_bau_pvp_prata','jpg'),
(195,345,'Doce de Halloween','Pode ser usado para obter recompensas no evento de Halloween',0,0,0,0,1000,NULL,'jpg'),
(196,346,'Abóbora','Pode ser esculpida pelo artesão para criar uma bela decoração de Halloween. Coloque este item no primeiro espaço da oficina e utilize seu artesão.',0,0,0,0,1000,NULL,'jpg'),
(197,347,'Cabeça de Abóbora','Uma abóbora dessas era usada pelo Cavaleiro Sem Cabeça enquanto ele cavalgava pelas noites escuras. Durante o Halloween, viajantes levam cabeças assim até Thriller Bark como oferenda ao Cavaleiro Sem Cabeça para que ele não amaldiçoe sua sorte. Clique em Usar assim que chegar em Thriller Bark.',0,0,0,0,1000,'entrega_cabeca_abobora','jpg'),
(198,327,'Contrato de extermínio da ameaça fantasma','Alguns mercadores estão com os negócios prejudicados por causa dos rumores de navios fantasmas assombrando os mares, eles estão pedindo ajuda para lidar com essa ameaça. Clique em Usar quando tiver derrotado pelo menos 20 Navios Fantasmas.',0,0,0,0,1000,'abre_contrato_ameaca_fantasma','jpg'),
(199,269,'Fantasia de Halloween','Um de seus tripulantes usará uma fantasia de Halloween durante combates por 1 hora.',0,0,0,0,1000,'usa_fantasia_halloween','jpg'),
(200,327,'Instruções de combate','Ensina uma animação de combate aleatória. Ao usar este item veja os recursos disponíveis nas habilidades da tripulação.',0,0,0,0,10000,'obter_animacao_skill_aleatoria','jpg'),
(201,327,'Mensagem de um velho conhecido','Utilize este item para inicar a campanha de Enies Lobby',0,0,0,0,1,'iniciar_campanha_enies_lobby','jpg'),
(202,97,'Kit de reparos de Navio','Material utilizado para reparar os mais graves estragos em navios.',0,0,0,0,50000,NULL,'jpg'),
(203,338,'Chave do portão de Enies Lobby','Utilize 3 chaves dessas para abrir o portão principal de Enies Lobby.',0,0,0,0,1,NULL,'jpg'),
(204,373,'Doce de Natal','Pode ser usado para conseguir recompensas do evento de Natal',0,0,0,0,10000,NULL,'png'),
(205,349,'Taça de Champanhe','Pode ser usado para conseguir recompensas do evento de Ano Novo',0,0,0,0,10000,'NULL','jpg'),
(206,97,'Bau do Torneio','Bau Concedido ao campeão do torneio!',0,0,0,0,0,'abre_pacote_torneio','jpg'),
(207,397,'Ovo Surpresa da Carrot','Ao abrir voce pode receber itens valiosos.\r\n',0,0,0,0,0,'abre_ovo_carrot','png')
ON DUPLICATE KEY UPDATE `img`=VALUES(`img`), `nome`=VALUES(`nome`), `descricao`=VALUES(`descricao`), `mergulho`=VALUES(`mergulho`), `zona`=VALUES(`zona`), `mining`=VALUES(`mining`), `madeira`=VALUES(`madeira`), `preco`=VALUES(`preco`), `method`=VALUES(`method`), `img_format`=VALUES(`img_format`);

-- 4. tb_item_comida: 11 linhas (espelho de Data/comidas.json)
INSERT INTO `tb_item_comida` (`cod_comida`,`nome`,`descricao`,`hp_recuperado`,`mp_recuperado`,`img`,`requisito_lvl`,`mergulho`) VALUES
(1,'Bolinhos de carne','Carne moída, ovo, cheiro verde, cebola, pimenta-do-reino e farinha de trigo.',100,0,62,1,1),
(2,'Sopa','Cebola, carne, tomate, batata, cenoura, mandioca, cheiro verde e temperos diversos.\r\n\r\n',200,0,37,2,1),
(3,'Macarrão com legumes','Macarrão, missô, ovo, cenoura e cheiro verde.',250,0,38,3,1),
(4,'Bolo','Ovo, açúcar, leite, farinha de trigo,  fermento, manteiga, creme de leite, leite condensado e leite de coco.',300,0,88,4,1),
(5,'Carne','Carne de Boi',400,0,36,5,1),
(11,'Sushi','Arroz, vinagre, açúcar, sal, ajinomoto, shoyu, hondashi, cenoura, gengibre e nori',500,0,122,6,2),
(13,'Lasanha','Carne, creme de leite, farinha, presunto, sal, sal, cebola e molho de tomate',600,0,124,7,2),
(15,'Carne de Rei dos Mares','Porção pequena',700,0,126,8,2),
(16,'Hambúrger Vegetariano','Hamburger vegetal, cebola crua, alface, tomate e maionese artesanal.',750,0,392,10,0),
(17,'Panetone','Pão doce de natal com fragrância discreta de baunilha e recheio de frutas secas: damasco, laranja, limão, figo, maçã, cidra e a uva passa.',1400,0,374,0,0),
(18,'Hambúrger','Hamburger de picanha, cheddar, cebola crua, alface, tomate e maionese artesanal.',800,0,392,10,0)
ON DUPLICATE KEY UPDATE `nome`=VALUES(`nome`), `descricao`=VALUES(`descricao`), `hp_recuperado`=VALUES(`hp_recuperado`), `mp_recuperado`=VALUES(`mp_recuperado`), `img`=VALUES(`img`), `requisito_lvl`=VALUES(`requisito_lvl`), `mergulho`=VALUES(`mergulho`);

-- 4. tb_item_remedio: 10 linhas (espelho de Data/remedios.json)
INSERT INTO `tb_item_remedio` (`cod_remedio`,`nome`,`descricao`,`hp_recuperado`,`mp_recuperado`,`img`,`requisito_lvl`,`mergulho`) VALUES
(2,'Xarope Restaurador','Feito com ervas medicinais, restaura o HP do paciente.',100,0,112,1,1),
(3,'Xarope Restaurador Reforçado','Feito com ervas medicinais, restaura o HP do paciente.',150,0,114,2,0),
(5,'Comprimido Restaurador','Composto químico que restaura o HP do paciente',200,0,98,3,1),
(6,'Comprimido Restaurador Reforça','Composto químico que restaura o HP do paciente',250,0,111,4,0),
(8,'Cápsula Restauradora Genérica','Forte composição química que restaura o HP do paciente.',300,0,94,5,2),
(9,'Cápsula Restauradora Genérica ','Forte composição química que restaura o HP do paciente.',350,0,96,6,0),
(11,'Cápsula Restauradora','Forte composição química que restaura o HP do paciente.',400,0,115,7,2),
(12,'Cápsula Restauradora Reforçada','Forte composição química que restaura o HP do paciente.',450,0,117,8,0),
(14,'Restoration Ball','Remédio concentrado que restaura o HP do paciente',500,0,67,9,3),
(16,'Super Cápsula Restauradora','Composição quimica extra forte que restaura o HP do paciente.',700,0,393,10,0)
ON DUPLICATE KEY UPDATE `nome`=VALUES(`nome`), `descricao`=VALUES(`descricao`), `hp_recuperado`=VALUES(`hp_recuperado`), `mp_recuperado`=VALUES(`mp_recuperado`), `img`=VALUES(`img`), `requisito_lvl`=VALUES(`requisito_lvl`), `mergulho`=VALUES(`mergulho`);

-- 5. tb_akuma: 70 akumas (Data/akumas.yaml; tipo logia=8 paramecia=9 zoan=10)
INSERT INTO `tb_akuma` (`cod`,`cod_akuma`,`nome`,`descricao`,`tipo`,`img`,`categoria`) VALUES
(1,1,'Gomu Gomu no Mi','Permite ao usuário ter um corpo de borracha.',9,36,8),
(3,3,'Sube Sube no Mi','Permite ao usuário adquirir um corpo escorregadio',9,12,8),
(4,4,'Bomu Bomu no Mi','Permite ao usuário explodir partes do seu corpo inclusive cabelo, meleca do nariz e bafo',9,32,8),
(5,5,'Kilo Kilo no Mi','Permite ao usuário alterar seu peso desde 1 a 10.000 kg',9,20,8),
(7,7,'Doru Doru no Mi','Permite ao usuário produzir cera do seu corpo e moldá-la em qualquer forma que quiser.',9,11,8),
(8,8,'Baku Baku no Mi','Permite ao usuário expandir sua boca em grandes proporções, mastigar e comer qualquer coisa, desde madeira até os mais fortes metais.',9,8,8),
(10,10,'Supa Supa no Mi','Permite ao usuário adquirir um corpo composto completamente de aço e transformar qualquer parte do mesmo em lâminas de aço para atacar',9,5,8),
(11,11,'Toge Toge no Mi','Permite ao usuário brotar espinhos de qualquer parte do seu corpo que podem atravessar paredes de pedra.',9,12,8),
(12,12,'Ori Ori no Mi','Permite ao usuário colocar algemas de ferro em seus inimigos',9,15,8),
(13,13,'Bane Bane no Mi','Permite ao usuário transformar suas pernas em molas.',9,19,8),
(15,15,'Noro Noro no Mi','Permite ao usuário lançar raios de Noroma Fótons que diminui a velocidade de qualquer coisa',9,14,8),
(19,19,'Sabi Sabi no Mi','Permite ao usuário enferrujar objetos metálicos e quebrá-los',9,8,8),
(20,20,'Shari Shari no Mi','Permite ao usuário transformar seus braços e pés em rodas, girando-os em alta velocidade',9,50,8),
(21,21,'Horo Horo no Mi','Permite ao usuário criar e controlar hormônios especiais que podem afetar qualquer um',9,40,8),
(23,23,'Kage Kage no Mi','Permite ao usuário manifestar e controlar sombras em uma forma física, podendo alterar a forma ou o tamanho, colocar uma sombra em um cadáver sem vida para criar um zombie e trocar de lugar com uma para evitar ataques físicos',9,48,8),
(26,26,'Toshi Toshi no Mi','Permite ao usuário manipular a idade de pessoas ou objetos',9,7,8),
(30,30,'Wara Wara no Mi','Permite ao usuário criar e manipular palha à vontade, com a palha tendo propriedades de redirecionar danos.',9,22,8),
(31,31,'Oto Oto no Mi','Permite ao usuário transformar partes de seu corpo em instrumentos musicais e tocar música com uma variedade de efeitos destrutivos.',9,6,8),
(32,32,'Mero Mero no Mi','Concede ao usuário o poder de transformar qualquer ser humano, que tenha pensamentos luxuriosos ou apaixonados, em pedra.',9,25,8),
(33,33,'Doku Doku no Mi','Permite ao usuário produzir e controlar veneno, além de conceder imunidade ao mesmo',9,55,8),
(35,35,'Choki Choki no Mi','Permite ao usuário transformar os dedos e mãos em tesouras que cortam qualquer material como se fosse papel',9,23,8),
(36,36,'Gura Gura no Mi','Permite ao usuário criar ondas de choque com força suficiente para criar um terremoto',9,55,8),
(37,37,'Kira Kira no Mi','Permite ao usuário transformar seu corpo em diamante.',9,1,8),
(38,38,'Woshu Woshu no Mi','Permite ao usuário literalmente "lavar e pendurar para secar" as pessoas e objetos como se fossem roupas',9,60,8),
(39,39,'Fuwa Fuwa no Mi','Permite ao usuário tornar objetos e o próprio corpo leves e controlá-los',9,48,8),
(40,40,'Deka Deka no Mi','Permite ao usuário aumentar seu tamanho',9,48,8),
(41,41,'Mato Mato no Mi','Dá habilidades ao usuário de uma perfeita precisão',9,54,8),
(42,42,'Fuku Fuku no Mi','Permite ao usuário criar roupas e outros trajes a partir de folhas ou pedras',9,46,8),
(44,44,'Buki Buki no Mi','Dá ao usuário a capacidade de mudar suas partes do corpo em armas',9,33,8),
(46,46,'Beta Beta no Mi','Permite ao usuário criar, e controlar uma espécie de substância pegajosa e explosiva',9,29,8),
(47,47,'Zushi Zushi no Mi','Permite ao usuário manipular a gravidade em torno de um local escolhido, enviando forças gravitacionais',9,28,8),
(48,48,'Bari Bari no Mi','Permite ao usuário criar barreiras para defender ou atacar à vontade',9,54,8),
(50,50,'Mochi Mochi no Mi','Permite ao usuário criar, controlar e se transformar em massa',9,11,8),
(51,51,'Hito Hito no Mi, Modelo Nika','Permite ao usuário se transformar no lendário "Deus do Sol" Nika e ganhar seus atributos, notavelmente um corpo com 100% de propriedades da borracha.',10,36,8),
(52,52,'Ushi Ushi no Mi, Modelo Bisão','Permite ao usuário transformar em um bisão híbrido e em um bisão completo à vontade.',10,48,8),
(53,53,'Tori Tori no Mi, Modelo Falcão','Permite o usuário se transformar em um híbrido metade homem metade falcão ou em um falcão completo.',10,30,8),
(54,54,'Mogu Mogu no Mi','Dá ao usuário a capacidade de se transformar em uma toupeira gigante ou um híbrido de toupeira-humana',10,30,8),
(55,55,'Inu Inu no Mi, Modelo:Chacal','Permite ao usuário transformar em um chacal híbrido e um chacal completo à vontade',10,47,8),
(56,56,'Neko Neko no Mi, Modelo Leopar','Permite ao usuário transformar-se num Leopardo Hibrido, num Leopardo completo',10,49,8),
(57,57,'Inu Inu no Mi, Modelo Lobo','Permite ao usuário se transformar um lobisomem híbrido e um lobisomem completo quando quiser',10,50,8),
(58,58,'Ushi Ushi no Mi, Modelo Girafa','Permite ao usuário transformar-se em um híbrido (metade girafa e metade humanoide) ou em uma girafa completa à vontade',10,47,8),
(58,58,'Ryu Ryu no Mi, Modelo Alossaur','Permite ao usuário se transformar em um alossauro híbrido e um alossauro completo à vontade',10,53,8),
(59,59,'Hebi Hebi no Mi, Modelo Naja R','',10,1,8),
(60,60,'Hebi Hebi no Mi, Modelo Anacon','Permite ao usuário se transformar em uma anaconda híbrida ou completa à vontade.',10,40,8),
(62,62,'Hito Hito no Mi, Modelo Daibut','permite ao usuário se transformar em um Daibutsu (estátua do gigante Buda).',10,25,8),
(62,62,'Zou Zou no Mi, Modelo Mamute','Permite ao usuário se transformar em mamute completo e híbrido',10,60,8),
(63,63,'Uo Uo no Mi Modelo Seiryu','Permite ao usuário se transformar em uma forma híbrida e completa de um Dragão Azul à vontade.',10,64,8),
(64,64,'Hebi Hebi no Mi, Modelo Yamata','Permite ao usuário se transformar em uma versão híbrida e completa do Yamata no Orochi, um dragão serpentino de oito cabeças.',10,65,8),
(64,64,'Ryu Ryu no Mi, Modelo Espinoss','Permite ao usuário se transformar em um espinossauro híbrido e um espinossauro completo à vontade',10,64,8),
(65,65,'Ryu Ryu no Mi, Modelo Pteranod','Permite ao usuário se transformar em um pteranodonte híbrido e um pteranodonte completo à vontade.',10,49,8),
(66,66,'Ryu Ryu no Mi, Modelo Braquios','Permite ao usuário se transformar em um braquiossauro híbrido e um braquiossauro completo à vontade.',10,29,8),
(67,67,'Ryu Ryu no Mi, Modelo Paquicef','Permite ao usuário se transformar em uma versão híbrida e completa de um paquicefalossauro à vontade.',10,28,8),
(68,68,'Inu Inu no Mi, Modelo Okuchi n','Permite ao usuário se transformar em uma forma híbrida e completa de uma divindade lobo',10,23,8),
(69,69,'Neko Neko no Mi, Modelo Dentes','Permite ao usuário se transformar em uma versão híbrida e completa de um tigre dentes de sabre à vontade.',10,53,8),
(70,70,'Ryu Ryu no Mi, Modelo Tricerat','Permite que o usuário se transforme em uma versão animal ou híbrida de um Triceratops,',10,57,8),
(71,71,'Uma Uma no Mi, Modelo Pegasus','Dá a habilidade de se transformar em um Pégaso.',10,60,8),
(72,72,'Moku Moku no Mi','Permite ao usuário criar, controlar e se transformar em fumaça à vontade',8,17,8),
(73,73,'Suna Suna no Mi','permite ao usuário criar, controlar e se transformar em areia à vontade, podendo controlar os mais diversos tipos desta.',8,9,8),
(74,74,'Mera Mera no Mi','Permite ao usuário criar, controlar e se transformar em chamas à vontade.',8,63,8),
(75,75,'Goro Goro no Mi','Permite ao usuário criar, controlar e transformar-se em eletricidade à vontade',8,21,8),
(76,76,'Hie Hie no Mi','Permite ao usuário criar, controlar e se transformar em gelo',8,31,8),
(77,77,'Yami Yami no Mi','Permite ao usuário criar e controlar as trevas à vontade',8,26,8),
(78,78,'Pika Pika no Mi','Permite ao usuário criar, controlar e se transformar em luz à vontade',8,57,8),
(79,79,'Magu Magu no Mi','Permite ao usuário se tornar, controlar e gerar magma',8,68,8),
(80,80,'Susu Susu no Mi','Permite ao usuário criar, controlar e se transformar em fuligem à vontade',8,62,8),
(81,81,'Numa Numa no Mi','Permite ao usuário tornar-se o elemento de "pântano"',8,52,8),
(82,82,'Gasu Gasu no Mi','Permite ao usuário criar, controlar e se transformar em gás à vontade',8,28,8),
(83,83,'Yuki Yuki no Mi','Permite ao usuário criar, controlar e se transformar em elemento de "neve" à vontade',8,29,8),
(84,84,'Mori Mori no Mi','Permitindo que o usuário produza plantas',8,54,8),
(85,85,'Hito Hito no Mi','Permite que seu usuário se transforme em um híbrido de humano e um ser humano completo à vontade.',10,21,8)
ON DUPLICATE KEY UPDATE `nome`=VALUES(`nome`), `descricao`=VALUES(`descricao`), `tipo`=VALUES(`tipo`), `img`=VALUES(`img`), `categoria`=VALUES(`categoria`);

-- 6. tb_ilha_mod: 48 ilhas (obrigatoria; sem ela restaurante/materiais dividem por zero)
INSERT INTO `tb_ilha_mod` (`ilha`,`mod`,`mod_venda`) VALUES
(1,1,0.8),
(2,1,0.8),
(3,1,0.8),
(4,1,0.8),
(5,1,0.8),
(6,1,0.8),
(7,1,0.8),
(8,1,0.8),
(9,1,0.8),
(10,1,0.8),
(11,1,0.8),
(12,1,0.8),
(13,1,0.8),
(14,1,0.8),
(15,1,0.8),
(16,1,0.8),
(17,1,0.8),
(18,1,0.8),
(19,1,0.8),
(20,1,0.8),
(21,1,0.8),
(22,1,0.8),
(23,1,0.8),
(24,1,0.8),
(25,1,0.8),
(26,1,0.8),
(27,1,0.8),
(28,1,0.8),
(29,1,0.8),
(30,1,0.8),
(31,1,0.8),
(32,1,0.8),
(33,1,0.8),
(34,1,0.8),
(35,1,0.8),
(36,1,0.8),
(37,1,0.8),
(38,1,0.8),
(39,1,0.8),
(40,1,0.8),
(41,1,0.8),
(42,1,0.8),
(43,1,0.8),
(44,1,0.8),
(45,1,0.8),
(46,1,0.8),
(47,1,0.8),
(101,1,0.8)
ON DUPLICATE KEY UPDATE `mod`=VALUES(`mod`), `mod_venda`=VALUES(`mod_venda`);
-- tb_ilha_recurso: 48 ilhas (estoque inicial; recurso_gerado 0=madeira 1=ferro 2=trigo)
INSERT INTO `tb_ilha_recurso` (`ilha`,`recurso_0`,`recurso_1`,`recurso_2`,`recurso_gerado`) VALUES
(1,10000,5000,2000,1),
(2,10000,5000,2000,2),
(3,10000,5000,2000,0),
(4,10000,5000,2000,1),
(5,10000,5000,2000,2),
(6,10000,5000,2000,0),
(7,10000,5000,2000,1),
(8,10000,5000,2000,2),
(9,10000,5000,2000,0),
(10,10000,5000,2000,1),
(11,10000,5000,2000,2),
(12,10000,5000,2000,0),
(13,10000,5000,2000,1),
(14,10000,5000,2000,2),
(15,10000,5000,2000,0),
(16,10000,5000,2000,1),
(17,10000,5000,2000,2),
(18,10000,5000,2000,0),
(19,10000,5000,2000,1),
(20,10000,5000,2000,2),
(21,10000,5000,2000,0),
(22,10000,5000,2000,1),
(23,10000,5000,2000,2),
(24,10000,5000,2000,0),
(25,10000,5000,2000,1),
(26,10000,5000,2000,2),
(27,10000,5000,2000,0),
(28,10000,5000,2000,1),
(29,10000,5000,2000,2),
(30,10000,5000,2000,0),
(31,10000,5000,2000,1),
(32,10000,5000,2000,2),
(33,10000,5000,2000,0),
(34,10000,5000,2000,1),
(35,10000,5000,2000,2),
(36,10000,5000,2000,0),
(37,10000,5000,2000,1),
(38,10000,5000,2000,2),
(39,10000,5000,2000,0),
(40,10000,5000,2000,1),
(41,10000,5000,2000,2),
(42,10000,5000,2000,0),
(43,10000,5000,2000,1),
(44,10000,5000,2000,2),
(45,10000,5000,2000,0),
(46,10000,5000,2000,1),
(47,10000,5000,2000,2),
(101,10000,5000,2000,2)
ON DUPLICATE KEY UPDATE `recurso_0`=VALUES(`recurso_0`), `recurso_1`=VALUES(`recurso_1`), `recurso_2`=VALUES(`recurso_2`), `recurso_gerado`=VALUES(`recurso_gerado`);

-- 7. tb_variavel_global: 17 variaveis normalizadas (sem NULL que gera deprecation)
DELETE FROM `tb_variavel_global` WHERE `variavel` IN ('BALANCO_VENDA_DOBRAO','RDP','ADF','VENCEDORES_ERA_PIRATA','VENCEDORES_ERA_MARINHA','IDS_ACESSO_IMPEL_DOWN','IDS_ACESSO_ENIES_LOBBY','ALMIRANTES','YONKOUS','EVENTO_PERIODICO_ATIVO','VENCEDORES_INCURSAO','TOTAL_HAKI_TREINOS','VARIAVEL_COLISEU','STATUS_COLISEU','ERA_ATUAL','BATALHA_PONEGLYPH_ATUAL','ULTIMO_RESET_HP_BOSS');
INSERT INTO `tb_variavel_global` (`variavel`,`valor_int`,`valor_varchar`) VALUES
('BALANCO_VENDA_DOBRAO',0,NULL),
('RDP',0,''),
('ADF',0,''),
('VENCEDORES_ERA_PIRATA',0,''),
('VENCEDORES_ERA_MARINHA',0,''),
('IDS_ACESSO_IMPEL_DOWN',0,''),
('IDS_ACESSO_ENIES_LOBBY',0,''),
('ALMIRANTES',0,''),
('YONKOUS',0,''),
('EVENTO_PERIODICO_ATIVO',0,'eventoLadroesTesouro'),
('VENCEDORES_INCURSAO',0,''),
('TOTAL_HAKI_TREINOS',0,NULL),
('VARIAVEL_COLISEU',0,''),
('STATUS_COLISEU',0,''),
('ERA_ATUAL',0,'2026-2'),
('BATALHA_PONEGLYPH_ATUAL',0,'2026-6'),
('ULTIMO_RESET_HP_BOSS',0,NULL);

-- 8. tb_item_acessorio: 70 acessorios (ids de tb_ilha_itens tipo 0; preco = qnt^2*1000)
INSERT INTO `tb_item_acessorio` (`cod_acessorio`,`nome`,`descricao`,`bonus_atr`,`bonus_atr_qnt`,`img`,`mergulho`) VALUES
(1,'Amuleto de Ataque 1','Acessorio artesanal que aumenta ataque em 1.',1,1,1,1),
(2,'Amuleto de Defesa 2','Acessorio artesanal que aumenta defesa em 1.',2,1,1,1),
(3,'Amuleto de Agilidade 3','Acessorio artesanal que aumenta agilidade em 1.',3,1,1,1),
(4,'Amuleto de Resistencia 4','Acessorio artesanal que aumenta resistencia em 1.',4,1,1,1),
(5,'Amuleto de Precisao 5','Acessorio artesanal que aumenta precisao em 1.',5,1,1,1),
(6,'Amuleto de Destreza 6','Acessorio artesanal que aumenta destreza em 1.',6,1,1,1),
(7,'Amuleto de Percepcao 7','Acessorio artesanal que aumenta percepcao em 2.',7,2,1,1),
(8,'Amuleto de Vitalidade 8','Acessorio artesanal que aumenta vitalidade em 2.',8,2,1,1),
(9,'Amuleto de Ataque 9','Acessorio artesanal que aumenta ataque em 1.',1,1,1,1),
(10,'Amuleto de Defesa 10','Acessorio artesanal que aumenta defesa em 1.',2,1,1,1),
(11,'Amuleto de Agilidade 11','Acessorio artesanal que aumenta agilidade em 2.',3,2,1,1),
(12,'Amuleto de Resistencia 12','Acessorio artesanal que aumenta resistencia em 2.',4,2,1,1),
(13,'Amuleto de Precisao 13','Acessorio artesanal que aumenta precisao em 1.',5,1,1,1),
(14,'Amuleto de Destreza 14','Acessorio artesanal que aumenta destreza em 1.',6,1,1,1),
(15,'Amuleto de Percepcao 15','Acessorio artesanal que aumenta percepcao em 2.',7,2,1,1),
(16,'Amuleto de Vitalidade 16','Acessorio artesanal que aumenta vitalidade em 2.',8,2,1,1),
(17,'Amuleto de Ataque 17','Acessorio artesanal que aumenta ataque em 1.',1,1,1,1),
(18,'Amuleto de Defesa 18','Acessorio artesanal que aumenta defesa em 1.',2,1,1,1),
(19,'Amuleto de Agilidade 19','Acessorio artesanal que aumenta agilidade em 2.',3,2,1,1),
(20,'Amuleto de Resistencia 20','Acessorio artesanal que aumenta resistencia em 2.',4,2,1,1),
(21,'Amuleto de Precisao 21','Acessorio artesanal que aumenta precisao em 1.',5,1,1,1),
(22,'Amuleto de Destreza 22','Acessorio artesanal que aumenta destreza em 1.',6,1,1,1),
(23,'Amuleto de Percepcao 23','Acessorio artesanal que aumenta percepcao em 2.',7,2,1,1),
(24,'Amuleto de Vitalidade 24','Acessorio artesanal que aumenta vitalidade em 2.',8,2,1,1),
(25,'Amuleto de Ataque 25','Acessorio artesanal que aumenta ataque em 1.',1,1,1,1),
(26,'Amuleto de Defesa 26','Acessorio artesanal que aumenta defesa em 1.',2,1,1,1),
(27,'Amuleto de Agilidade 27','Acessorio artesanal que aumenta agilidade em 2.',3,2,1,1),
(28,'Amuleto de Resistencia 28','Acessorio artesanal que aumenta resistencia em 2.',4,2,1,1),
(29,'Amuleto de Precisao 29','Acessorio artesanal que aumenta precisao em 1.',5,1,1,1),
(30,'Amuleto de Destreza 30','Acessorio artesanal que aumenta destreza em 1.',6,1,1,1),
(31,'Amuleto de Percepcao 31','Acessorio artesanal que aumenta percepcao em 2.',7,2,1,1),
(32,'Amuleto de Vitalidade 32','Acessorio artesanal que aumenta vitalidade em 2.',8,2,1,1),
(55,'Amuleto de Percepcao 55','Acessorio artesanal que aumenta percepcao em 1.',7,1,1,1),
(56,'Amuleto de Vitalidade 56','Acessorio artesanal que aumenta vitalidade em 1.',8,1,1,1),
(57,'Amuleto de Ataque 57','Acessorio artesanal que aumenta ataque em 1.',1,1,1,1),
(59,'Amuleto de Agilidade 59','Acessorio artesanal que aumenta agilidade em 3.',3,3,1,1),
(60,'Amuleto de Resistencia 60','Acessorio artesanal que aumenta resistencia em 3.',4,3,1,1),
(61,'Amuleto de Precisao 61','Acessorio artesanal que aumenta precisao em 3.',5,3,1,1),
(62,'Amuleto de Destreza 62','Acessorio artesanal que aumenta destreza em 3.',6,3,1,1),
(63,'Amuleto de Percepcao 63','Acessorio artesanal que aumenta percepcao em 3.',7,3,1,1),
(69,'Amuleto de Precisao 69','Acessorio artesanal que aumenta precisao em 3.',5,3,1,1),
(70,'Amuleto de Destreza 70','Acessorio artesanal que aumenta destreza em 3.',6,3,1,1),
(71,'Amuleto de Percepcao 71','Acessorio artesanal que aumenta percepcao em 3.',7,3,1,1),
(72,'Amuleto de Vitalidade 72','Acessorio artesanal que aumenta vitalidade em 3.',8,3,1,1),
(73,'Amuleto de Ataque 73','Acessorio artesanal que aumenta ataque em 3.',1,3,1,1),
(79,'Amuleto de Percepcao 79','Acessorio artesanal que aumenta percepcao em 3.',7,3,1,1),
(80,'Amuleto de Vitalidade 80','Acessorio artesanal que aumenta vitalidade em 3.',8,3,1,1),
(81,'Amuleto de Ataque 81','Acessorio artesanal que aumenta ataque em 3.',1,3,1,1),
(82,'Amuleto de Defesa 82','Acessorio artesanal que aumenta defesa em 3.',2,3,1,1),
(83,'Amuleto de Agilidade 83','Acessorio artesanal que aumenta agilidade em 3.',3,3,1,1),
(89,'Amuleto de Ataque 89','Acessorio artesanal que aumenta ataque em 3.',1,3,1,1),
(90,'Amuleto de Defesa 90','Acessorio artesanal que aumenta defesa em 3.',2,3,1,1),
(91,'Amuleto de Agilidade 91','Acessorio artesanal que aumenta agilidade em 3.',3,3,1,1),
(92,'Amuleto de Resistencia 92','Acessorio artesanal que aumenta resistencia em 3.',4,3,1,1),
(93,'Amuleto de Precisao 93','Acessorio artesanal que aumenta precisao em 3.',5,3,1,1),
(99,'Amuleto de Agilidade 99','Acessorio artesanal que aumenta agilidade em 3.',3,3,1,1),
(100,'Amuleto de Resistencia 100','Acessorio artesanal que aumenta resistencia em 3.',4,3,1,1),
(101,'Amuleto de Precisao 101','Acessorio artesanal que aumenta precisao em 3.',5,3,1,1),
(102,'Amuleto de Destreza 102','Acessorio artesanal que aumenta destreza em 3.',6,3,1,1),
(103,'Amuleto de Percepcao 103','Acessorio artesanal que aumenta percepcao em 3.',7,3,1,1),
(109,'Amuleto de Precisao 109','Acessorio artesanal que aumenta precisao em 3.',5,3,1,1),
(110,'Amuleto de Destreza 110','Acessorio artesanal que aumenta destreza em 3.',6,3,1,1),
(111,'Amuleto de Percepcao 111','Acessorio artesanal que aumenta percepcao em 3.',7,3,1,1),
(112,'Amuleto de Vitalidade 112','Acessorio artesanal que aumenta vitalidade em 3.',8,3,1,1),
(113,'Amuleto de Ataque 113','Acessorio artesanal que aumenta ataque em 3.',1,3,1,1),
(119,'Amuleto de Percepcao 119','Acessorio artesanal que aumenta percepcao em 3.',7,3,1,1),
(120,'Amuleto de Vitalidade 120','Acessorio artesanal que aumenta vitalidade em 3.',8,3,1,1),
(121,'Amuleto de Ataque 121','Acessorio artesanal que aumenta ataque em 3.',1,3,1,1),
(122,'Amuleto de Defesa 122','Acessorio artesanal que aumenta defesa em 3.',2,3,1,1),
(123,'Amuleto de Agilidade 123','Acessorio artesanal que aumenta agilidade em 3.',3,3,1,1)
ON DUPLICATE KEY UPDATE `nome`=VALUES(`nome`), `descricao`=VALUES(`descricao`), `bonus_atr`=VALUES(`bonus_atr`), `bonus_atr_qnt`=VALUES(`bonus_atr_qnt`), `img`=VALUES(`img`), `mergulho`=VALUES(`mergulho`);

-- 9. Partes de navio (ids referenciados em tb_ilha_itens tipos 3/4/5/12)
INSERT INTO `tb_item_navio_casco` (`cod_casco`,`nome`,`descricao`,`bonus`,`img`,`requisito_lvl`,`preco`,`mergulho`,`kairouseki`) VALUES
(1,'Casco de Madeira','Casco simples de madeira reforcada.',100,1,1,5000,1,0),
(2,'Casco Reforcado','Casco com chapas extras de madeira e ferro.',250,1,10,20000,1,0)
ON DUPLICATE KEY UPDATE `nome`=VALUES(`nome`), `descricao`=VALUES(`descricao`), `bonus`=VALUES(`bonus`), `img`=VALUES(`img`), `requisito_lvl`=VALUES(`requisito_lvl`), `preco`=VALUES(`preco`), `mergulho`=VALUES(`mergulho`), `kairouseki`=VALUES(`kairouseki`);
INSERT INTO `tb_item_navio_leme` (`cod_leme`,`nome`,`descricao`,`bonus`,`img`,`requisito_lvl`,`preco`,`mergulho`) VALUES
(1,'Leme Simples','Leme de madeira bem equilibrado.',5,1,1,5000,1)
ON DUPLICATE KEY UPDATE `nome`=VALUES(`nome`), `descricao`=VALUES(`descricao`), `bonus`=VALUES(`bonus`), `img`=VALUES(`img`), `requisito_lvl`=VALUES(`requisito_lvl`), `preco`=VALUES(`preco`), `mergulho`=VALUES(`mergulho`);
INSERT INTO `tb_item_navio_velas` (`cod_velas`,`nome`,`descricao`,`bonus`,`img`,`requisito_lvl`,`preco`,`mergulho`) VALUES
(1,'Velas de Lona','Velas de lona resistente ao vento.',5,1,1,5000,1)
ON DUPLICATE KEY UPDATE `nome`=VALUES(`nome`), `descricao`=VALUES(`descricao`), `bonus`=VALUES(`bonus`), `img`=VALUES(`img`), `requisito_lvl`=VALUES(`requisito_lvl`), `preco`=VALUES(`preco`), `mergulho`=VALUES(`mergulho`);
INSERT INTO `tb_item_navio_canhao` (`cod_canhao`,`nome`,`descricao`,`bonus`,`img`,`requisito_lvl`,`preco`,`mergulho`) VALUES
(1,'Canhao de Ferro','Canhao de ferro fundido para defesa do navio.',10,1,1,10000,1)
ON DUPLICATE KEY UPDATE `nome`=VALUES(`nome`), `descricao`=VALUES(`descricao`), `bonus`=VALUES(`bonus`), `img`=VALUES(`img`), `requisito_lvl`=VALUES(`requisito_lvl`), `preco`=VALUES(`preco`), `mergulho`=VALUES(`mergulho`);

-- 10. Receitas minimas (1 por oficina, lvl 1, reagents das ilhas iniciais)
INSERT INTO `tb_combinacoes_carpinteiro` (`cod_receita`,`aleatorio`,`1`,`1_t`,`1_q`,`2`,`2_t`,`2_q`,`3`,`3_t`,`3_q`,`4`,`4_t`,`4_q`,`5`,`5_t`,`5_q`,`6`,`6_t`,`6_q`,`7`,`7_t`,`7_q`,`8`,`8_t`,`8_q`,`lvl`,`cod`,`tipo`,`quant`,`visivel`) VALUES
(1,0,35,15,2,74,15,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,75,15,1,1)
ON DUPLICATE KEY UPDATE `aleatorio`=VALUES(`aleatorio`), `1`=VALUES(`1`), `1_t`=VALUES(`1_t`), `1_q`=VALUES(`1_q`), `2`=VALUES(`2`), `2_t`=VALUES(`2_t`), `2_q`=VALUES(`2_q`), `3`=VALUES(`3`), `3_t`=VALUES(`3_t`), `3_q`=VALUES(`3_q`), `4`=VALUES(`4`), `4_t`=VALUES(`4_t`), `4_q`=VALUES(`4_q`), `5`=VALUES(`5`), `5_t`=VALUES(`5_t`), `5_q`=VALUES(`5_q`), `6`=VALUES(`6`), `6_t`=VALUES(`6_t`), `6_q`=VALUES(`6_q`), `7`=VALUES(`7`), `7_t`=VALUES(`7_t`), `7_q`=VALUES(`7_q`), `8`=VALUES(`8`), `8_t`=VALUES(`8_t`), `8_q`=VALUES(`8_q`), `lvl`=VALUES(`lvl`), `cod`=VALUES(`cod`), `tipo`=VALUES(`tipo`), `quant`=VALUES(`quant`), `visivel`=VALUES(`visivel`);
INSERT INTO `tb_combinacoes_artesao` (`cod_receita`,`aleatorio`,`1`,`1_t`,`1_q`,`2`,`2_t`,`2_q`,`3`,`3_t`,`3_q`,`4`,`4_t`,`4_q`,`5`,`5_t`,`5_q`,`6`,`6_t`,`6_q`,`7`,`7_t`,`7_q`,`8`,`8_t`,`8_q`,`lvl`,`cod`,`tipo`,`quant`,`visivel`) VALUES
(1,0,37,15,2,73,15,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,55,0,1,1)
ON DUPLICATE KEY UPDATE `aleatorio`=VALUES(`aleatorio`), `1`=VALUES(`1`), `1_t`=VALUES(`1_t`), `1_q`=VALUES(`1_q`), `2`=VALUES(`2`), `2_t`=VALUES(`2_t`), `2_q`=VALUES(`2_q`), `3`=VALUES(`3`), `3_t`=VALUES(`3_t`), `3_q`=VALUES(`3_q`), `4`=VALUES(`4`), `4_t`=VALUES(`4_t`), `4_q`=VALUES(`4_q`), `5`=VALUES(`5`), `5_t`=VALUES(`5_t`), `5_q`=VALUES(`5_q`), `6`=VALUES(`6`), `6_t`=VALUES(`6_t`), `6_q`=VALUES(`6_q`), `7`=VALUES(`7`), `7_t`=VALUES(`7_t`), `7_q`=VALUES(`7_q`), `8`=VALUES(`8`), `8_t`=VALUES(`8_t`), `8_q`=VALUES(`8_q`), `lvl`=VALUES(`lvl`), `cod`=VALUES(`cod`), `tipo`=VALUES(`tipo`), `quant`=VALUES(`quant`), `visivel`=VALUES(`visivel`);
INSERT INTO `tb_combinacoes_forja` (`cod_receita`,`aleatorio`,`1`,`1_t`,`1_q`,`2`,`2_t`,`2_q`,`3`,`3_t`,`3_q`,`4`,`4_t`,`4_q`,`5`,`5_t`,`5_q`,`6`,`6_t`,`6_q`,`7`,`7_t`,`7_q`,`8`,`8_t`,`8_q`,`lvl`,`cod`,`tipo`,`quant`,`visivel`) VALUES
(1,0,73,15,2,74,15,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,4,14,1,1)
ON DUPLICATE KEY UPDATE `aleatorio`=VALUES(`aleatorio`), `1`=VALUES(`1`), `1_t`=VALUES(`1_t`), `1_q`=VALUES(`1_q`), `2`=VALUES(`2`), `2_t`=VALUES(`2_t`), `2_q`=VALUES(`2_q`), `3`=VALUES(`3`), `3_t`=VALUES(`3_t`), `3_q`=VALUES(`3_q`), `4`=VALUES(`4`), `4_t`=VALUES(`4_t`), `4_q`=VALUES(`4_q`), `5`=VALUES(`5`), `5_t`=VALUES(`5_t`), `5_q`=VALUES(`5_q`), `6`=VALUES(`6`), `6_t`=VALUES(`6_t`), `6_q`=VALUES(`6_q`), `7`=VALUES(`7`), `7_t`=VALUES(`7_t`), `7_q`=VALUES(`7_q`), `8`=VALUES(`8`), `8_t`=VALUES(`8_t`), `8_q`=VALUES(`8_q`), `lvl`=VALUES(`lvl`), `cod`=VALUES(`cod`), `tipo`=VALUES(`tipo`), `quant`=VALUES(`quant`), `visivel`=VALUES(`visivel`);

-- 11. tb_ilha_personagens: 576 recrutaveis (12 por ilha, imgs de Data/personagens.yaml)
INSERT INTO `tb_ilha_personagens` (`ilha`,`img`) VALUES
(1,2),
(1,25),
(1,32),
(1,44),
(1,81),
(1,90),
(1,120),
(1,156),
(1,178),
(1,193),
(1,234),
(1,298),
(2,20),
(2,30),
(2,42),
(2,67),
(2,87),
(2,117),
(2,149),
(2,172),
(2,184),
(2,216),
(2,296),
(2,303),
(3,28),
(3,40),
(3,51),
(3,85),
(3,113),
(3,124),
(3,169),
(3,182),
(3,203),
(3,279),
(3,301),
(3,308),
(4,33),
(4,45),
(4,83),
(4,107),
(4,121),
(4,158),
(4,180),
(4,194),
(4,273),
(4,299),
(4,306),
(4,313),
(5,43),
(5,74),
(5,89),
(5,118),
(5,154),
(5,177),
(5,192),
(5,229),
(5,297),
(5,304),
(5,311),
(5,318),
(6,61),
(6,86),
(6,116),
(6,143),
(6,171),
(6,183),
(6,207),
(6,280),
(6,302),
(6,309),
(6,316),
(6,325),
(7,84),
(7,108),
(7,123),
(7,159),
(7,181),
(7,202),
(7,278),
(7,300),
(7,307),
(7,314),
(7,322),
(7,330),
(8,90),
(8,120),
(8,156),
(8,178),
(8,193),
(8,234),
(8,298),
(8,305),
(8,312),
(8,319),
(8,328),
(8,335),
(9,117),
(9,149),
(9,172),
(9,184),
(9,216),
(9,296),
(9,303),
(9,310),
(9,317),
(9,326),
(9,333),
(9,340),
(10,124),
(10,169),
(10,182),
(10,203),
(10,279),
(10,301),
(10,308),
(10,315),
(10,323),
(10,331),
(10,338),
(10,345),
(11,158),
(11,180),
(11,194),
(11,273),
(11,299),
(11,306),
(11,313),
(11,320),
(11,329),
(11,336),
(11,343),
(11,351),
(12,177),
(12,192),
(12,229),
(12,297),
(12,304),
(12,311),
(12,318),
(12,327),
(12,334),
(12,341),
(12,349),
(12,12),
(13,183),
(13,207),
(13,280),
(13,302),
(13,309),
(13,316),
(13,325),
(13,332),
(13,339),
(13,347),
(13,3),
(13,26),
(14,202),
(14,278),
(14,300),
(14,307),
(14,314),
(14,322),
(14,330),
(14,337),
(14,344),
(14,357),
(14,21),
(14,31),
(15,234),
(15,298),
(15,305),
(15,312),
(15,319),
(15,328),
(15,335),
(15,342),
(15,350),
(15,16),
(15,29),
(15,41),
(16,296),
(16,303),
(16,310),
(16,317),
(16,326),
(16,333),
(16,340),
(16,348),
(16,9),
(16,27),
(16,39),
(16,47),
(17,301),
(17,308),
(17,315),
(17,323),
(17,331),
(17,338),
(17,345),
(17,2)
ON DUPLICATE KEY UPDATE `ilha`=VALUES(`ilha`);
INSERT INTO `tb_ilha_personagens` (`ilha`,`img`) VALUES
(17,25),
(17,32),
(17,44),
(17,81),
(18,306),
(18,313),
(18,320),
(18,329),
(18,336),
(18,343),
(18,351),
(18,20),
(18,30),
(18,42),
(18,67),
(18,87),
(19,311),
(19,318),
(19,327),
(19,334),
(19,341),
(19,349),
(19,12),
(19,28),
(19,40),
(19,51),
(19,85),
(19,113),
(20,316),
(20,325),
(20,332),
(20,339),
(20,347),
(20,3),
(20,26),
(20,33),
(20,45),
(20,83),
(20,107),
(20,121),
(21,322),
(21,330),
(21,337),
(21,344),
(21,357),
(21,21),
(21,31),
(21,43),
(21,74),
(21,89),
(21,118),
(21,154),
(22,328),
(22,335),
(22,342),
(22,350),
(22,16),
(22,29),
(22,41),
(22,61),
(22,86),
(22,116),
(22,143),
(22,171),
(23,333),
(23,340),
(23,348),
(23,9),
(23,27),
(23,39),
(23,47),
(23,84),
(23,108),
(23,123),
(23,159),
(23,181),
(24,338),
(24,345),
(24,2),
(24,25),
(24,32),
(24,44),
(24,81),
(24,90),
(24,120),
(24,156),
(24,178),
(24,193),
(25,343),
(25,351),
(25,20),
(25,30),
(25,42),
(25,67),
(25,87),
(25,117),
(25,149),
(25,172),
(25,184),
(25,216),
(26,349),
(26,12),
(26,28),
(26,40),
(26,51),
(26,85),
(26,113),
(26,124),
(26,169),
(26,182),
(26,203),
(26,279),
(27,3),
(27,26),
(27,33),
(27,45),
(27,83),
(27,107),
(27,121),
(27,158),
(27,180),
(27,194),
(27,273),
(27,299),
(28,21),
(28,31),
(28,43),
(28,74),
(28,89),
(28,118),
(28,154),
(28,177),
(28,192),
(28,229),
(28,297),
(28,304),
(29,29),
(29,41),
(29,61),
(29,86),
(29,116),
(29,143),
(29,171),
(29,183),
(29,207),
(29,280),
(29,302),
(29,309),
(30,39),
(30,47),
(30,84),
(30,108),
(30,123),
(30,159),
(30,181),
(30,202),
(30,278),
(30,300),
(30,307),
(30,314),
(31,44),
(31,81),
(31,90),
(31,120),
(31,156),
(31,178),
(31,193),
(31,234),
(31,298),
(31,305),
(31,312),
(31,319),
(32,67),
(32,87),
(32,117),
(32,149),
(32,172),
(32,184),
(32,216),
(32,296),
(32,303),
(32,310),
(32,317),
(32,326),
(33,85),
(33,113),
(33,124),
(33,169),
(33,182),
(33,203),
(33,279),
(33,301),
(33,308),
(33,315),
(33,323),
(33,331),
(34,107),
(34,121),
(34,158),
(34,180)
ON DUPLICATE KEY UPDATE `ilha`=VALUES(`ilha`);
INSERT INTO `tb_ilha_personagens` (`ilha`,`img`) VALUES
(34,194),
(34,273),
(34,299),
(34,306),
(34,313),
(34,320),
(34,329),
(34,336),
(35,118),
(35,154),
(35,177),
(35,192),
(35,229),
(35,297),
(35,304),
(35,311),
(35,318),
(35,327),
(35,334),
(35,341),
(36,143),
(36,171),
(36,183),
(36,207),
(36,280),
(36,302),
(36,309),
(36,316),
(36,325),
(36,332),
(36,339),
(36,347),
(37,159),
(37,181),
(37,202),
(37,278),
(37,300),
(37,307),
(37,314),
(37,322),
(37,330),
(37,337),
(37,344),
(37,357),
(38,178),
(38,193),
(38,234),
(38,298),
(38,305),
(38,312),
(38,319),
(38,328),
(38,335),
(38,342),
(38,350),
(38,16),
(39,184),
(39,216),
(39,296),
(39,303),
(39,310),
(39,317),
(39,326),
(39,333),
(39,340),
(39,348),
(39,9),
(39,27),
(40,203),
(40,279),
(40,301),
(40,308),
(40,315),
(40,323),
(40,331),
(40,338),
(40,345),
(40,2),
(40,25),
(40,32),
(41,273),
(41,299),
(41,306),
(41,313),
(41,320),
(41,329),
(41,336),
(41,343),
(41,351),
(41,20),
(41,30),
(41,42),
(42,297),
(42,304),
(42,311),
(42,318),
(42,327),
(42,334),
(42,341),
(42,349),
(42,12),
(42,28),
(42,40),
(42,51),
(43,302),
(43,309),
(43,316),
(43,325),
(43,332),
(43,339),
(43,347),
(43,3),
(43,26),
(43,33),
(43,45),
(43,83),
(44,307),
(44,314),
(44,322),
(44,330),
(44,337),
(44,344),
(44,357),
(44,21),
(44,31),
(44,43),
(44,74),
(44,89),
(45,312),
(45,319),
(45,328),
(45,335),
(45,342),
(45,350),
(45,16),
(45,29),
(45,41),
(45,61),
(45,86),
(45,116),
(46,317),
(46,326),
(46,333),
(46,340),
(46,348),
(46,9),
(46,27),
(46,39),
(46,47),
(46,84),
(46,108),
(46,123),
(47,323),
(47,331),
(47,338),
(47,345),
(47,2),
(47,25),
(47,32),
(47,44),
(47,81),
(47,90),
(47,120),
(47,156),
(101,329),
(101,336),
(101,343),
(101,351),
(101,20),
(101,30),
(101,42),
(101,67),
(101,87),
(101,117),
(101,149),
(101,172)
ON DUPLICATE KEY UPDATE `ilha`=VALUES(`ilha`);

-- 12. Noticias, forum e mensagens globais (conteudo local minimo)
INSERT INTO `tb_noticias` (`cod_noticia`,`nome`,`texto`,`autor`,`banner`) VALUES
(1,'Bem-vindo ao Sugoi local','O mundo local esta de pe: complete as missoes da Ilha Dawn, recrute tripulantes e navegue pelo East Blue.','Equipe Local',NULL),
(2,'Mercado aberto','Acessorios, equipamentos, comida e materiais ja estao a venda nas ilhas.','Equipe Local',NULL)
ON DUPLICATE KEY UPDATE `nome`=VALUES(`nome`), `texto`=VALUES(`texto`), `autor`=VALUES(`autor`), `banner`=VALUES(`banner`);
INSERT INTO `tb_news_coo` (`id`,`msg`) VALUES
(1,'Tripulacoes novas comecam na Ilha Dawn: complete missoes para desbloquear sistemas.'),
(2,'O mercado das ilhas iniciais ja esta abastecido.')
ON DUPLICATE KEY UPDATE `msg`=VALUES(`msg`);
INSERT INTO `tb_forum_categoria` (`id`,`nome`,`permite_topico_jogador`,`descricao`,`agrupamento`,`icon`) VALUES
(1,'Geral',1,'Conversas gerais da tripulacao.',1,NULL),
(2,'Duvidas e ajuda',1,'Perguntas sobre o jogo local.',1,NULL),
(3,'Anuncios',0,'Avisos da equipe local.',0,NULL)
ON DUPLICATE KEY UPDATE `nome`=VALUES(`nome`), `permite_topico_jogador`=VALUES(`permite_topico_jogador`), `descricao`=VALUES(`descricao`), `agrupamento`=VALUES(`agrupamento`), `icon`=VALUES(`icon`);
INSERT INTO `tb_mensagens_globais` (`id`,`assunto`,`mensagem`) VALUES
(1,'Bem-vindo','Bem-vindo ao servidor local do Sugoi Game. Boa viagem!')
ON DUPLICATE KEY UPDATE `assunto`=VALUES(`assunto`), `mensagem`=VALUES(`mensagem`);

-- 12b. tb_realizacoes: conquistas minimas (tipo 0=geral; cat 1=nivel 2=reputacao 3=pvp 4=pve)
INSERT INTO `tb_realizacoes` (`cod_realizacao`,`tipo`,`categoria`,`nome`,`descricao`,`pontos`,`titulo`) VALUES
(1,0,1,'Primeiros passos','Alcance o nivel 2 com o capitao.',10,0),
(2,0,1,'Marinheiro experiente','Alcance o nivel 10 com o capitao.',50,0),
(3,0,2,'Boa reputacao','Acumule reputacao positiva nas ilhas.',25,0),
(4,0,3,'Primeira vitoria PvP','Venca um combate contra outra tripulacao.',25,0),
(5,0,4,'Cacador de recompensas','Complete a primeira missao de uma ilha.',10,0),
(6,0,4,'Chefe derrotado','Derrote o chefe de uma ilha.',50,0)
ON DUPLICATE KEY UPDATE `tipo`=VALUES(`tipo`), `categoria`=VALUES(`categoria`), `nome`=VALUES(`nome`), `descricao`=VALUES(`descricao`), `pontos`=VALUES(`pontos`), `titulo`=VALUES(`titulo`);

-- 13. tb_vip: backfill para tripulacoes existentes (tb_vip_planos fica vazia, sem pagamento)
INSERT INTO `tb_vip` (`id`) SELECT `id` FROM `tb_usuarios` WHERE `id` NOT IN (SELECT `id` FROM `tb_vip`);

-- 14. tb_ilha_personagens: personagens novos 370-433 (Wano/Egghead/Elbaf e era atual)
-- Personagens novos 370-433 como recrutaveis (idempotente).
INSERT IGNORE INTO `tb_ilha_personagens` (`ilha`,`img`) VALUES
(46,370),
(46,371),
(46,372),
(46,373),
(46,374),
(46,375),
(46,376),
(46,377),
(44,378),
(44,379),
(44,380),
(44,381),
(44,382),
(44,383),
(44,384),
(44,385),
(43,386),
(47,387),
(43,388),
(43,389),
(47,390),
(47,391),
(47,392),
(47,393),
(44,394),
(44,395),
(44,396),
(44,397),
(44,398),
(44,399),
(43,400),
(43,401),
(43,402),
(43,403),
(46,404),
(46,405),
(46,406),
(46,407),
(46,408),
(35,409),
(35,410),
(35,411),
(35,412),
(35,413),
(35,414),
(37,415),
(37,416),
(37,417),
(42,418),
(42,419),
(42,420),
(42,421),
(42,422),
(42,423),
(45,424),
(45,425),
(45,426),
(45,427),
(45,428),
(45,429),
(45,430),
(45,431),
(45,432),
(45,433);

-- 15. Casco no estaleiro da 7a ilha de cada mar (Loguetown e equivalentes):
-- o objetivo "Compre um novo casco" surge na 7a ilha, mas o dado oficial so
-- vende casco na 4a ilha de cada mar, forcando viagem de volta.
INSERT IGNORE INTO `tb_ilha_itens` (`ilha`, `cod_item`, `tipo_item`) VALUES
(7,1,3),(14,1,3),(21,1,3),(28,1,3);

-- 16. Mundo vivo: 40 tripulacoes controladas pela maquina (bots).
-- Mundo vivo: tripulacoes controladas pela maquina (bots) como jogadores reais.
ALTER TABLE tb_usuarios ADD COLUMN IF NOT EXISTS is_bot TINYINT UNSIGNED NOT NULL DEFAULT 0;
ALTER TABLE tb_usuarios ADD COLUMN IF NOT EXISTS bot_ritmo TINYINT UNSIGNED NOT NULL DEFAULT 2;
ALTER TABLE tb_usuarios ADD COLUMN IF NOT EXISTS bot_protecao_ate BIGINT NOT NULL DEFAULT 0;
ALTER TABLE tb_combate_bot ADD COLUMN IF NOT EXISTS bot_tripulacao_id INT NULL;
INSERT INTO tb_variavel_global (variavel, valor_int, valor_varchar)
  SELECT 'BOTS_ULTIMA_SIMULACAO', 0, NULL
  WHERE NOT EXISTS (SELECT 1 FROM tb_variavel_global WHERE variavel = 'BOTS_ULTIMA_SIMULACAO');
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9001,'e0193b88bc0c92e76f14cd3ee51a6cbb','bot01@mundo-vivo.local','sem-login-bot','Ronan Vex',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9001,9001,'Maré Rubra',1,2,1,309,71,309,71,45293,'010514036860010530124039090815234224',49,1,0,UNIX_TIMESTAMP(),1,3);
INSERT IGNORE INTO tb_vip (id) VALUES (9001);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9001,3,1,1,1,1,400,400,3);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9001,900000,370,4200,4200,100,100,0,9000,349642,18,'Ronan Vex',3,3490,15,9,32,9,34,19,12,15,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900000,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900000 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9001,900001,8,3800,3800,100,100,0,7000,271731,14,'Sara Baía',2,2420,11,23,10,18,13,6,31,17,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900001,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900001 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9001,900002,24,4100,4100,100,100,0,8500,334558,17,'Yuri Rio',2,3279,27,17,8,16,13,18,29,13,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900002,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900002 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9001,900003,121,4000,4000,100,100,0,8000,305430,16,'Sara Vela',2,2804,16,16,9,21,12,12,20,31,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900003,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900003 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9001,900004,101,3900,3900,100,100,0,7500,291938,15,'Sara Rio',3,2393,18,10,21,8,28,24,12,12,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900004,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900004 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9001,900005,141,3900,3900,100,100,0,7500,282973,15,'Yuri Onda',3,2499,19,8,18,16,25,22,15,10,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900005,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900005 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9001,900006,263,3900,3900,100,100,0,7500,282954,15,'Bia Serra',2,2712,19,16,16,15,12,12,27,16,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900006,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900006 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900000 WHERE id = 9001 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9001 WHERE conta_id = 9001;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9002,'5e1ad6f9dbd734ac00746d22b8acf1a9','bot02@mundo-vivo.local','sem-login-bot','Kael Dourado',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9002,9002,'Lâmina do Sul',1,2,0,309,71,309,71,40030,'050620047257120426133238010820193722',49,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9002);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9002,3,1,1,1,1,400,400,3);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9002,900020,372,4000,4000,100,100,0,8000,302891,16,'Kael Dourado',3,2789,15,10,26,11,33,17,16,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900020,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900020 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9002,900021,239,3800,3800,100,100,0,7000,263796,14,'Nils Rocha',2,2126,27,17,12,16,8,9,17,23,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900021,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900021 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9002,900022,389,3900,3900,100,100,0,7500,280408,15,'Bruno Porto',3,2627,15,11,13,14,28,27,14,11,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900022,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900022 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9002,900023,196,3700,3700,100,100,0,6500,246398,13,'Paula Rio',2,1802,17,15,7,18,14,13,19,22,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900023,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900023 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9002,900024,271,3700,3700,100,100,0,6500,250684,13,'Sara Coral',2,1869,23,17,7,13,10,7,23,25,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900024,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900024 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9002,900025,203,3800,3800,100,100,0,7000,268136,14,'Nina Coral',2,2368,19,20,8,16,9,13,21,23,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900025,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900025 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9002,900026,107,3900,3900,100,100,0,7500,287111,15,'Igor Areia',1,2532,35,6,14,10,13,25,15,15,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900026,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900026 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900020 WHERE id = 9002 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9002 WHERE conta_id = 9002;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9003,'bcf9994db2deed7ff0840d969717db58','bot03@mundo-vivo.local','sem-login-bot','Sora Kamaitachi',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9003,9003,'Vento Cortante',1,2,0,331,19,331,19,38186,'010118056760040531143745100614224419',42,1,0,UNIX_TIMESTAMP(),1,3);
INSERT IGNORE INTO tb_vip (id) VALUES (9003);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9003,2,1,1,1,1,300,300,3);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9003,900040,371,3900,3900,100,100,0,7500,293218,15,'Sora Kamaitachi',3,2604,10,14,23,11,18,26,16,15,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900040,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900040 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9003,900041,181,3800,3800,100,100,0,7000,261115,14,'Rui Sal',1,2061,32,14,18,18,13,13,12,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900041,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900041 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9003,900042,328,3500,3500,100,100,0,5500,205646,11,'Freya Névoa',1,1588,29,16,14,14,14,18,5,7,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900042,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900042 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9003,900043,89,3600,3600,100,100,0,6000,223803,12,'Alice Porto',3,1727,12,10,25,11,21,26,9,7,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900043,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900043 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9003,900044,412,3600,3600,100,100,0,6000,221479,12,'Jack Sal',1,1890,20,13,21,9,8,25,13,12,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900044,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900044 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900040 WHERE id = 9003 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9003 WHERE conta_id = 9003;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9004,'377e189910f4c35f3b16b9133537fd9d','bot04@mundo-vivo.local','sem-login-bot','Bruno Falésia',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9004,9004,'Casco Partido',1,1,0,331,19,331,19,32529,'080817036959020125163239050617184218',42,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9004);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9004,2,1,1,1,1,300,300,2);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9004,900060,118,3700,3700,100,100,0,6500,242247,13,'Bruno Falésia',3,2117,14,8,25,12,24,20,12,10,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900060,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900060 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9004,900061,244,3400,3400,100,100,0,5000,189573,10,'Rui Rio',3,1435,10,10,17,11,23,22,13,7,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900061,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900061 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9004,900062,37,3600,3600,100,100,0,6000,229219,12,'Nina Vento',1,1462,28,9,16,12,10,22,11,13,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900062,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900062 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9004,900063,162,3300,3300,100,100,0,4500,161309,9,'Yuri Gelo',3,1075,13,7,17,12,25,20,8,7,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900063,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900063 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9004,900064,431,3400,3400,100,100,0,5000,187409,10,'Bruno Vela',1,1195,24,8,18,4,13,25,8,13,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900064,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900064 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900060 WHERE id = 9004 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9004 WHERE conta_id = 9004;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9005,'5a19dad6da86a674b4cb76d0418519fe','bot05@mundo-vivo.local','sem-login-bot','Mirela Prado',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9005,9005,'Olho de Vidro',1,1,0,335,48,335,48,30140,'060810056360010430123242140618164421',35,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9005);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9005,2,1,1,1,1,300,300,2);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9005,900080,381,3600,3600,100,100,0,6000,221275,12,'Mirela Prado',1,1535,30,16,19,12,8,21,8,7,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900080,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900080 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9005,900081,337,3300,3300,100,100,0,4500,171459,9,'Paula Vela',3,1090,11,9,14,4,30,18,12,11,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900081,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900081 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9005,900082,190,3500,3500,100,100,0,5500,204758,11,'Val Leme',2,1540,20,15,12,8,14,6,18,24,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900082,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900082 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9005,900083,68,3400,3400,100,100,0,5000,186398,10,'Pedro Porto',3,1227,12,11,14,7,24,18,12,15,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900083,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900083 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9005,900084,167,3400,3400,100,100,0,5000,194425,10,'Caio Coral',1,1019,26,16,11,10,7,24,9,10,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900084,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900084 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900080 WHERE id = 9005 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9005 WHERE conta_id = 9005;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9006,'21e299b60850be4b725e9c12f18d2d73','bot06@mundo-vivo.local','sem-login-bot','Otávio Serra',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9006,9006,'Dente de Serra',1,1,0,335,48,335,48,27789,'020715046059020832103643100413163624',35,1,0,UNIX_TIMESTAMP(),1,1);
INSERT IGNORE INTO tb_vip (id) VALUES (9006);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9006,2,1,1,1,0,300,300,2);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9006,900100,222,3500,3500,100,100,0,5500,200448,11,'Otávio Serra',3,1510,15,11,18,9,16,25,13,10,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900100,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900100 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9006,900101,395,3100,3100,100,100,0,3500,128849,7,'Jack Casco',2,569,10,11,13,17,8,8,22,12,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900101,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900101 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9006,900102,322,3400,3400,100,100,0,5000,186905,10,'Pedro Sal',1,1373,24,14,9,12,16,21,9,8,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900102,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900102 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9006,900103,206,3400,3400,100,100,0,5000,193294,10,'Rui Vento',2,1279,19,13,7,14,16,12,16,16,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900103,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900103 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9006,900104,282,3200,3200,100,100,0,4000,143327,8,'Igor Farol',3,700,12,11,15,10,18,18,10,11,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900104,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900104 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900100 WHERE id = 9006 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9006 WHERE conta_id = 9006;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9007,'849b6a772df74b28d8d78ce54c2e794d','bot07@mundo-vivo.local','sem-login-bot','Lia Neblina',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9007,9007,'Névoa Baixa',1,1,0,368,76,368,76,26064,'060213086657010730113546120420214019',28,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9007);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9007,2,1,1,1,0,300,300,2);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9007,900120,388,3400,3400,100,100,0,5000,182696,10,'Lia Neblina',2,1488,10,14,6,12,10,14,27,20,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900120,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900120 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9007,900121,330,3200,3200,100,100,0,4000,142846,8,'Erik Coral',3,850,14,8,15,9,27,14,9,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900121,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900121 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9007,900122,310,3300,3300,100,100,0,4500,166175,9,'Alice Sal',1,852,21,11,11,6,12,25,12,11,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900122,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900122 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9007,900123,200,3300,3300,100,100,0,4500,165608,9,'Clara Leme',3,845,11,11,19,8,30,18,7,5,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900123,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900123 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9007,900124,165,3100,3100,100,100,0,3500,125512,7,'Helena Baía',1,657,24,6,16,13,6,18,9,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900124,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900124 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900120 WHERE id = 9007 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9007 WHERE conta_id = 9007;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9008,'77dbf276744c87384fe3f01019ca108b','bot08@mundo-vivo.local','sem-login-bot','Igor Salitre',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9008,9008,'Sal e Pólvora',1,1,0,368,76,368,76,23367,'080717056855110729143238010517244220',28,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9008);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9008,2,0,1,1,0,300,300,1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9008,900140,296,3300,3300,100,100,0,4500,170287,9,'Igor Salitre',2,1177,16,16,6,13,11,10,20,17,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900140,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900140 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9008,900141,273,2900,2900,100,100,0,2500,91034,5,'Erik Onda',1,687,20,9,17,8,7,19,8,5,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900141,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900141 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9008,900142,428,3200,3200,100,100,0,4000,144125,8,'Caio Gelo',1,788,21,10,16,12,12,18,8,8,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900142,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900142 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9008,900143,309,3100,3100,100,100,0,3500,125200,7,'Val Serra',1,672,22,16,15,12,7,12,5,12,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900143,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900143 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9008,900144,250,3100,3100,100,100,0,3500,120424,7,'Morgana Baía',2,590,19,17,7,8,8,11,19,12,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900144,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900144 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900140 WHERE id = 9008 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9008 WHERE conta_id = 9008;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9009,'86dacb1bcef5872ed4aff649e53d5be2','bot09@mundo-vivo.local','sem-login-bot','Teo Amarra',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9009,9009,'Âncora Solta',1,0,0,352,52,352,52,20289,'050417086458110830144045010115214122',21,1,0,UNIX_TIMESTAMP(),1,1);
INSERT IGNORE INTO tb_vip (id) VALUES (9009);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9009,1,0,1,1,0,200,200,1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9009,900160,307,3200,3200,100,100,0,4000,148904,8,'Teo Amarra',1,1119,23,4,22,6,11,22,7,10,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900160,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900160 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9009,900161,365,2800,2800,100,100,0,2000,64276,4,'Caio Sal',2,369,16,15,8,15,7,6,12,10,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900161,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900161 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9009,900162,265,3100,3100,100,100,0,3500,120446,7,'Otto Brisa',3,664,11,12,22,5,16,18,9,8,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900162,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900162 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900160 WHERE id = 9009 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9009 WHERE conta_id = 9009;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9010,'f0c2290cb611ffbe1dfbc9b83d3f7464','bot10@mundo-vivo.local','sem-login-bot','Nina Deriva',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9010,9010,'Rota Perdida',1,0,0,352,52,352,52,18261,'020413066054110829163242110315174022',21,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9010);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9010,1,0,1,1,0,200,200,1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9010,900180,376,3100,3100,100,100,0,3500,123966,7,'Nina Deriva',2,688,20,15,9,12,4,9,17,15,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900180,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900180 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9010,900181,57,2900,2900,100,100,0,2500,83541,5,'Marco Leme',3,419,9,5,18,9,14,17,8,13,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900181,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900181 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9010,900182,43,2800,2800,100,100,0,2000,60484,4,'Ronan Leme',2,404,12,14,6,8,6,12,17,14,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900182,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900182 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900180 WHERE id = 9010 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9010 WHERE conta_id = 9010;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9011,'c83acfb3dabd24ec2a26c43caf12cc70','bot11@mundo-vivo.local','sem-login-bot','Caio Maralto',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9011,9011,'Maré Alta',1,0,0,373,30,373,30,16085,'090615057453020531133344080619194618',14,1,0,UNIX_TIMESTAMP(),1,1);
INSERT IGNORE INTO tb_vip (id) VALUES (9011);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9011,1,0,1,1,0,200,200,1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9011,900200,359,3000,3000,100,100,0,3000,108710,6,'Caio Maralto',1,613,21,8,15,8,7,22,9,7,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900200,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900200 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9011,900201,133,2800,2800,100,100,0,2000,67208,4,'Otto Coral',2,373,11,11,9,6,6,11,18,17,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900201,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900201 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9011,900202,332,2900,2900,100,100,0,2500,82372,5,'Kael Coral',2,575,17,12,6,10,6,9,13,20,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900202,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900202 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900200 WHERE id = 9011 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9011 WHERE conta_id = 9011;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9012,'3cee7fba9e0c6dcb4e258042519a9b64','bot12@mundo-vivo.local','sem-login-bot','Rui Ondina',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9012,9012,'Primeira Onda',1,0,0,373,30,373,30,13136,'060617056559040730123639130217194418',14,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9012);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9012,1,0,1,1,0,200,200,1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9012,900220,186,2900,2900,100,100,0,2500,81890,5,'Rui Ondina',3,710,10,5,17,6,22,16,9,8,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900220,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900220 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9012,900221,124,2800,2800,100,100,0,2000,68203,4,'Tom Serra',3,485,15,6,15,8,24,13,5,3,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900221,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900221 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9012,900222,189,2600,2600,100,100,0,1000,29053,2,'Pedro Vela',1,515,15,8,10,7,5,24,7,5,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900222,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900222 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900220 WHERE id = 9012 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9012 WHERE conta_id = 9012;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9013,'4c8ddd73bac3dc9c1850c2ab0d8b960a','bot13@mundo-vivo.local','sem-login-bot','Cap. Helena Vaz',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9013,9013,'Esquadra Leste',0,2,1,309,71,309,71,43149,'060519066358010528124045010317233722',49,1,0,UNIX_TIMESTAMP(),1,3);
INSERT IGNORE INTO tb_vip (id) VALUES (9013);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9013,3,1,1,1,1,400,400,3);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9013,900240,391,4100,4100,100,100,0,8500,322583,17,'Cap. Helena Vaz',3,2950,21,11,24,10,25,24,12,14,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900240,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900240 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9013,900241,416,4000,4000,100,100,0,8000,306134,16,'Caio Rocha',1,2863,34,9,16,10,14,30,11,13,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900241,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900241 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9013,900242,419,3900,3900,100,100,0,7500,290767,15,'Caio Onda',1,2612,27,14,13,14,12,27,12,14,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900242,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900242 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9013,900243,363,3900,3900,100,100,0,7500,290004,15,'Ronan Porto',1,2453,31,14,13,13,16,18,17,11,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900243,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900243 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9013,900244,114,3900,3900,100,100,0,7500,287973,15,'Diego Névoa',2,2531,27,19,13,15,5,16,18,20,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900244,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900244 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9013,900245,195,3900,3900,100,100,0,7500,282824,15,'Gabi Baía',2,2657,26,21,9,14,10,13,20,20,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900245,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900245 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9013,900246,256,3900,3900,100,100,0,7500,290813,15,'Luna Névoa',3,2635,19,7,22,11,33,25,7,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900246,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900246 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900240 WHERE id = 9013 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9013 WHERE conta_id = 9013;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9014,'cacaf37d3f6b20ba79a774fe5d3b4182','bot14@mundo-vivo.local','sem-login-bot','Sgt. Marco Luz',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9014,9014,'Patrulha Azul',0,1,0,331,19,331,19,35480,'060820056554050729123940010419223723',42,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9014);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9014,2,1,1,1,1,300,300,2);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9014,900260,414,3800,3800,100,100,0,7000,264259,14,'Sgt. Marco Luz',1,2063,28,11,16,12,16,23,11,12,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900260,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900260 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9014,900261,410,3600,3600,100,100,0,6000,222494,12,'Rosa Porto',3,1571,17,10,19,6,29,21,9,10,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900261,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900261 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9014,900262,52,3700,3700,100,100,0,6500,245607,13,'Morgana Névoa',2,1765,13,19,14,18,8,11,21,21,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900262,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900262 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9014,900263,411,3700,3700,100,100,0,6500,252202,13,'Tom Leme',1,1805,27,13,17,12,10,20,16,10,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900263,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900263 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9014,900264,404,3700,3700,100,100,0,6500,243467,13,'Pedro Areia',2,1741,17,14,11,20,11,9,23,20,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900264,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900264 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900260 WHERE id = 9014 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9014 WHERE conta_id = 9014;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9015,'3a907d092663e8428ce0de945a1e3e49','bot15@mundo-vivo.local','sem-login-bot','Ten. Paula Reis',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9015,9015,'Guarda do Porto',0,1,0,335,48,335,48,30819,'010511056256070229103745010114244623',35,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9015);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9015,2,1,1,1,1,300,300,2);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9015,900280,409,3600,3600,100,100,0,6000,225041,12,'Ten. Paula Reis',1,1726,28,15,16,13,8,18,9,14,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900280,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900280 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9015,900281,102,3400,3400,100,100,0,5000,191063,10,'Freya Casco',3,1222,10,7,20,8,28,18,8,14,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900281,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900281 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9015,900282,291,3400,3400,100,100,0,5000,190607,10,'Vera Brisa',1,1240,24,13,13,11,6,19,10,17,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900282,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900282 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9015,900283,371,3500,3500,100,100,0,5500,210654,11,'Mila Âncora',1,1322,29,17,18,6,11,9,14,13,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900283,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900283 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9015,900284,243,3400,3400,100,100,0,5000,186604,10,'Dario Areia',1,1160,15,13,14,12,14,18,13,14,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900284,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900284 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900280 WHERE id = 9015 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9015 WHERE conta_id = 9015;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9016,'743bf39225195498d462da3436ee7e54','bot16@mundo-vivo.local','sem-login-bot','Cap. Ivan Farol',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9016,9016,'Farol Seguro',0,1,0,368,76,368,76,25149,'070418056453010127153843050420213923',28,1,0,UNIX_TIMESTAMP(),1,1);
INSERT IGNORE INTO tb_vip (id) VALUES (9016);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9016,2,1,1,1,0,300,300,2);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9016,900300,418,3400,3400,100,100,0,5000,194658,10,'Cap. Ivan Farol',3,1410,9,15,21,7,19,22,8,12,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900300,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900300 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9016,900301,290,3200,3200,100,100,0,4000,140928,8,'Luan Areia',1,667,25,10,18,5,9,14,11,13,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900301,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900301 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9016,900302,193,3100,3100,100,100,0,3500,126245,7,'Bjorn Leme',1,899,21,11,11,8,5,24,9,12,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900302,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900302 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9016,900303,14,3300,3300,100,100,0,4500,169122,9,'Rui Porto',1,868,26,6,14,10,14,23,11,5,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900303,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900303 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9016,900304,348,3300,3300,100,100,0,4500,166102,9,'Nina Farol',3,867,18,11,16,8,15,26,5,10,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900304,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900304 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900300 WHERE id = 9016 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9016 WHERE conta_id = 9016;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9017,'0e024501db7000d3aa32bc6e98945cdd','bot17@mundo-vivo.local','sem-login-bot','Sgt. Luan Vigia',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9017,9017,'Vigia do Mar',0,1,0,352,52,352,52,20181,'090414086754060832103740010520194524',21,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9017);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9017,1,0,1,1,0,200,200,1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9017,900320,432,3200,3200,100,100,0,4000,149858,8,'Sgt. Luan Vigia',2,1051,20,17,8,14,4,8,16,18,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900320,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900320 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9017,900321,19,3100,3100,100,100,0,3500,121259,7,'Lia Rio',3,983,22,9,15,14,6,18,5,12,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900321,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900321 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9017,900322,272,2800,2800,100,100,0,2000,62275,4,'Nina Maré',1,204,23,9,14,9,5,17,6,6,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900322,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900322 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900320 WHERE id = 9017 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9017 WHERE conta_id = 9017;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9018,'524dba99d2e039ceb6a6a4b01ccfff64','bot18@mundo-vivo.local','sem-login-bot','Ten. Bia Ordem',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9018,9018,'Ordem e Sal',0,0,0,373,30,373,30,15011,'050818087252070528154039060117164618',14,1,0,UNIX_TIMESTAMP(),1,1);
INSERT IGNORE INTO tb_vip (id) VALUES (9018);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9018,1,0,1,1,0,200,200,1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9018,900340,410,3000,3000,100,100,0,3000,108748,6,'Ten. Bia Ordem',1,828,25,12,12,4,9,19,8,8,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900340,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900340 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9018,900341,43,2900,2900,100,100,0,2500,84344,5,'Sora Leme',2,655,14,11,11,11,6,7,21,12,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900341,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900341 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9018,900342,270,2700,2700,100,100,0,1500,41235,3,'Lia Gelo',3,108,13,6,15,5,20,14,6,6,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900342,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900342 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900340 WHERE id = 9018 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9018 WHERE conta_id = 9018;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9019,'d810232e34500fb0815e28e8c979e755','bot19@mundo-vivo.local','sem-login-bot','Dario Cinzento',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9019,9019,'Tubarão Cinza',1,3,2,309,71,309,71,55984,'070112066656070126124042060120173919',49,1,0,UNIX_TIMESTAMP(),1,3);
INSERT IGNORE INTO tb_vip (id) VALUES (9019);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9019,3,1,1,1,1,400,400,4);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9019,900360,373,4600,4600,100,100,0,11000,426897,22,'Dario Cinzento',1,4852,32,18,24,20,15,24,11,17,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900360,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900360 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9019,900361,98,4300,4300,100,100,0,9500,373048,19,'Bia Vento',3,3676,22,10,17,14,32,23,20,11,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900361,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900361 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9019,900362,329,4500,4500,100,100,0,10500,404335,21,'Kael Maré',1,4417,28,19,21,18,16,27,11,17,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900362,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900362 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9019,900363,207,4200,4200,100,100,0,9000,343850,18,'Tom Sal',2,3269,29,23,14,14,12,13,21,19,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900363,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900363 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9019,900364,106,4400,4400,100,100,0,10000,388611,20,'Sora Porto',2,4369,27,21,14,17,13,6,29,26,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900364,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900364 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9019,900365,349,4400,4400,100,100,0,10000,386824,20,'Helena Porto',3,4060,23,14,24,13,30,22,13,14,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900365,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900365 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9019,900366,377,4400,4400,100,100,0,10000,386882,20,'Rosa Maré',1,4132,40,15,20,13,17,18,12,18,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900366,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900366 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900360 WHERE id = 9019 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9019 WHERE conta_id = 9019;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9020,'b98a714c839a77e51d8490c60e9d332e','bot20@mundo-vivo.local','sem-login-bot','Val Ferro',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9020,9020,'Coração de Ferr',1,2,1,309,71,309,71,50728,'090611087254050728123445120619234318',49,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9020);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9020,3,1,1,1,1,400,400,4);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9020,900380,385,4400,4400,100,100,0,10000,380016,20,'Val Ferro',1,4074,28,17,22,16,19,21,11,19,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900380,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900380 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9020,900381,6,4200,4200,100,100,0,9000,348722,18,'Sara Sol',1,3281,35,19,15,13,10,21,18,14,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900381,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900381 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9020,900382,202,4200,4200,100,100,0,9000,345109,18,'Diego Coral',3,3528,18,13,24,8,36,26,10,10,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900382,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900382 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9020,900383,54,4300,4300,100,100,0,9500,368190,19,'Teo Rio',2,3785,23,19,17,16,16,11,22,25,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900383,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900383 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9020,900384,349,4200,4200,100,100,0,9000,352045,18,'Diego Vela',2,3263,26,11,17,19,9,16,27,20,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900384,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900384 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9020,900385,104,4000,4000,100,100,0,8000,310430,16,'Sora Onda',2,2594,17,24,10,15,11,14,22,24,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900385,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900385 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9020,900386,332,4200,4200,100,100,0,9000,342339,18,'Ronan Casco',2,3280,22,22,18,19,13,12,22,17,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900386,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900386 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900380 WHERE id = 9020 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9020 WHERE conta_id = 9020;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9021,'a623d21c2937b4400604ca9d255a7d2f','bot21@mundo-vivo.local','sem-login-bot','Morgana Sal',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9021,9021,'Sereia Negra',1,2,1,331,19,331,19,48441,'020417057053130130143744120119244321',42,1,0,UNIX_TIMESTAMP(),1,3);
INSERT IGNORE INTO tb_vip (id) VALUES (9021);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9021,3,1,1,1,1,400,400,3);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9021,900400,384,4300,4300,100,100,0,9500,369851,19,'Morgana Sal',1,3939,34,15,23,16,18,22,13,8,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900400,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900400 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9021,900401,280,4100,4100,100,100,0,8500,323683,17,'Mirela Sal',3,2956,14,15,22,13,27,25,9,16,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900401,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900401 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9021,900402,163,4000,4000,100,100,0,8000,306378,16,'Helena Sol',1,2705,32,15,15,10,18,27,7,13,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900402,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900402 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9021,900403,353,4200,4200,100,100,0,9000,350151,18,'Alice Leme',3,3709,20,15,20,11,34,17,15,13,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900403,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900403 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9021,900404,295,4000,4000,100,100,0,8000,309865,16,'Dario Maré',1,2701,36,9,25,11,8,27,13,8,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900404,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900404 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9021,900405,239,4200,4200,100,100,0,9000,344295,18,'Igor Gelo',3,3635,15,13,20,12,30,30,13,12,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900405,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900405 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9021,900406,278,4000,4000,100,100,0,8000,312521,16,'Sora Baía',1,2662,25,17,18,11,10,24,16,16,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900406,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900406 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900400 WHERE id = 9021 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9021 WHERE conta_id = 9021;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9022,'5a46ea6d37255bc4104dec40f1e59b16','bot22@mundo-vivo.local','sem-login-bot','Enzo Coral',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9022,9022,'Punho de Coral',1,1,0,335,48,335,48,36025,'030615046059080327153443070613213924',35,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9022);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9022,2,1,1,1,1,300,300,2);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9022,900420,424,3800,3800,100,100,0,7000,260008,14,'Enzo Coral',2,2180,17,18,11,17,12,10,25,19,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900420,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900420 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9022,900421,291,3700,3700,100,100,0,6500,252728,13,'Freya Areia',2,2136,15,20,5,19,12,9,20,25,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900421,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900421 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9022,900422,295,3700,3700,100,100,0,6500,251433,13,'Enzo Serra',2,2152,21,13,6,13,14,9,31,18,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900422,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900422 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9022,900423,254,3700,3700,100,100,0,6500,243191,13,'Marco Areia',1,1992,23,13,13,13,9,26,15,13,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900423,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900423 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9022,900424,68,3600,3600,100,100,0,6000,222229,12,'Mirela Coral',3,1886,21,15,20,8,16,18,9,14,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900424,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900424 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900420 WHERE id = 9022 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9022 WHERE conta_id = 9022;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9023,'d090e433720148a2b1940d5b48f79b12','bot23@mundo-vivo.local','sem-login-bot','Fábio Rasgo',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9023,9023,'Velas Rasgadas',1,1,0,368,76,368,76,30501,'090218077252070226133539060720243819',28,1,0,UNIX_TIMESTAMP(),1,1);
INSERT IGNORE INTO tb_vip (id) VALUES (9023);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9023,2,1,1,1,1,300,300,2);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9023,900440,425,3600,3600,100,100,0,6000,220437,12,'Fábio Rasgo',1,1911,25,15,18,10,19,15,8,11,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900440,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900440 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9023,900441,157,3200,3200,100,100,0,4000,150051,8,'Dario Coral',1,1087,23,5,9,10,13,25,8,12,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900441,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900441 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9023,900442,229,3400,3400,100,100,0,5000,193907,10,'Mila Névoa',1,1018,23,9,11,12,10,21,9,18,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900442,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900442 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9023,900443,171,3500,3500,100,100,0,5500,203532,11,'Alice Onda',3,1415,13,14,21,12,19,19,5,14,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900443,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900443 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9023,900444,59,3500,3500,100,100,0,5500,204985,11,'Diego Onda',3,1417,11,17,21,7,25,15,10,11,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900444,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900444 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900440 WHERE id = 9023 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9023 WHERE conta_id = 9023;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9024,'5e17f89fcc3d22fe0f8993ef3042afeb','bot24@mundo-vivo.local','sem-login-bot','Gabi Rota',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9024,9024,'Mapa Rasgado',1,1,0,352,52,352,52,22554,'010310077158130227104042100513184419',21,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9024);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9024,2,0,1,1,0,300,300,1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9024,900460,422,3300,3300,100,100,0,4500,167461,9,'Gabi Rota',1,1107,26,12,17,4,12,18,9,11,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900460,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900460 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9024,900461,14,2900,2900,100,100,0,2500,91455,5,'Nina Gelo',1,512,20,5,11,9,13,16,10,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900461,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900461 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9024,900462,351,3100,3100,100,100,0,3500,130894,7,'Vera Maré',2,779,15,18,6,13,10,10,13,16,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900462,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900462 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9024,900463,304,3000,3000,100,100,0,3000,103010,6,'Mila Baía',1,842,22,13,14,8,7,14,5,14,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900463,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900463 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9024,900464,431,3200,3200,100,100,0,4000,145199,8,'Luan Maré',3,748,11,9,18,5,25,22,6,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900464,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900464 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900460 WHERE id = 9024 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9024 WHERE conta_id = 9024;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9025,'8ac4099b5242bda0419b4838d1849d75','bot25@mundo-vivo.local','sem-login-bot','Tomás Baía',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9025,9025,'Baía Serena',1,0,0,428,31,428,31,13364,'040113047059080827163843030720174124',7,1,0,UNIX_TIMESTAMP(),1,1);
INSERT IGNORE INTO tb_vip (id) VALUES (9025);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9025,1,0,1,1,0,200,200,1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9025,900480,50,2900,2900,100,100,0,2500,91008,5,'Tomás Baía',1,355,19,6,12,13,5,18,11,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900480,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900480 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9025,900481,194,2800,2800,100,100,0,2000,73245,4,'Morgana Rio',2,262,18,14,10,11,6,5,10,15,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900481,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900481 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9025,900482,384,2800,2800,100,100,0,2000,67796,4,'Otto Maré',1,510,17,6,15,13,5,18,7,8,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900482,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900482 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900480 WHERE id = 9025 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9025 WHERE conta_id = 9025;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9026,'3ad153d38f3ac919a498e37103876524','bot26@mundo-vivo.local','sem-login-bot','Alice Brisa',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9026,9026,'Brisa Nova',1,0,0,428,31,428,31,10856,'050615066459090230123942070119244419',7,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9026);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9026,1,0,1,1,0,200,200,1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9026,900500,100,2800,2800,100,100,0,2000,71868,4,'Alice Brisa',2,435,13,12,13,10,9,11,15,6,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900500,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900500 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9026,900501,27,2500,2500,100,100,0,500,11826,1,'Kael Brisa',3,104,13,6,11,5,16,15,5,6,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900501,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900501 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9026,900502,222,2700,2700,100,100,0,1500,49937,3,'Bjorn Serra',2,349,14,13,8,8,4,11,11,16,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900502,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900502 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900500 WHERE id = 9026 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9026 WHERE conta_id = 9026;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9027,'0184faba8d34f001e62d872f229394e0','bot27@mundo-vivo.local','sem-login-bot','Yuri Gélido',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9027,9027,'Gelo Partido',1,4,2,170,31,170,31,61012,'060811086056010125123940140413224619',60,1,0,UNIX_TIMESTAMP(),1,3);
INSERT IGNORE INTO tb_vip (id) VALUES (9027);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9027,4,1,1,1,1,500,500,4);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9027,900520,387,4800,4800,100,100,0,12000,468777,24,'Yuri Gélido',2,5939,27,20,12,16,17,13,28,36,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900520,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900520 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9027,900521,333,4700,4700,100,100,0,11500,447043,23,'Ivan Baía',1,5441,40,22,20,18,13,25,12,15,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900521,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900521 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9027,900522,114,4600,4600,100,100,0,11000,423900,22,'Luan Onda',2,5279,25,17,15,23,11,13,30,27,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900522,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900522 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9027,900523,87,4700,4700,100,100,0,11500,441128,23,'Clara Vento',2,5733,23,20,12,28,20,13,25,24,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900523,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900523 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9027,900524,374,4600,4600,100,100,0,11000,427819,22,'Rui Maré',3,5012,17,19,30,13,27,26,12,17,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900524,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900524 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9027,900525,365,4500,4500,100,100,0,10500,408235,21,'Hugo Névoa',2,4565,26,13,11,22,11,18,29,27,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900525,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900525 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9027,900526,174,4700,4700,100,100,0,11500,451127,23,'Hugo Baía',2,5637,26,18,17,15,12,12,25,40,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900526,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900526 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9027,900527,144,4500,4500,100,100,0,10500,402627,21,'Jack Âncora',1,4809,38,11,22,21,9,26,12,18,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900527,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900527 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9027,900528,47,4700,4700,100,100,0,11500,448275,23,'Luan Casco',2,5569,26,24,19,15,8,13,25,35,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900528,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900528 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900520 WHERE id = 9027 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9027 WHERE conta_id = 9027;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9028,'45aec3022be1f8cd73a2ee87a8772165','bot28@mundo-vivo.local','sem-login-bot','Freya Aurora',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9028,9028,'Aurora Boreal',1,2,1,124,26,124,26,45112,'070610076357050129153242140519243924',60,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9028);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9028,3,1,1,1,1,400,400,3);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9028,900540,391,4200,4200,100,100,0,9000,346885,18,'Freya Aurora',2,3692,28,24,13,16,12,15,15,22,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900540,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900540 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9028,900541,271,4000,4000,100,100,0,8000,313480,16,'Bjorn Casco',3,2576,21,11,24,9,29,19,13,11,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900541,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900541 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9028,900542,52,4100,4100,100,100,0,8500,330640,17,'Diego Rio',1,3323,30,12,21,12,13,23,16,14,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900542,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900542 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9028,900543,379,3900,3900,100,100,0,7500,292295,15,'Pedro Vento',1,2714,37,13,10,13,10,23,12,15,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900543,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900543 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9028,900544,286,4100,4100,100,100,0,8500,326662,17,'Clara Brisa',2,3098,24,20,11,30,11,6,18,21,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900544,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900544 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9028,900545,120,4000,4000,100,100,0,8000,304326,16,'Rui Farol',3,2925,16,14,26,9,28,18,11,15,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900545,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900545 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9028,900546,53,4000,4000,100,100,0,8000,304073,16,'Helena Rio',2,2833,14,19,8,19,15,7,30,25,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900546,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900546 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900540 WHERE id = 9028 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9028 WHERE conta_id = 9028;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9029,'06a59ad31e1591c83730ec7883b84b4e','bot29@mundo-vivo.local','sem-login-bot','Bjorn Lobo',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9029,9029,'Lobo do Norte',1,1,0,107,25,107,25,35247,'070814057158060327163546100112224119',60,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9029);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9029,2,1,1,1,1,300,300,2);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9029,900560,390,3800,3800,100,100,0,7000,266598,14,'Bjorn Lobo',1,2115,28,18,11,8,14,25,14,11,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900560,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900560 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9029,900561,369,3700,3700,100,100,0,6500,249688,13,'Bjorn Brisa',1,1786,28,14,16,6,12,25,16,8,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900561,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900561 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9029,900562,76,3400,3400,100,100,0,5000,184300,10,'Mirela Névoa',3,1176,13,4,21,5,31,21,9,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900562,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900562 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9029,900563,372,3700,3700,100,100,0,6500,250006,13,'Marco Maré',3,1844,22,9,20,8,23,22,12,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900563,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900563 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9029,900564,187,3500,3500,100,100,0,5500,207378,11,'Helena Casco',2,1364,17,14,13,11,15,9,22,16,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900564,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900564 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900560 WHERE id = 9029 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9029 WHERE conta_id = 9029;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9030,'6bc48eb3eda967cc726ca1e8d32ed0a6','bot30@mundo-vivo.local','sem-login-bot','Cap. Sara Gelo',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9030,9030,'Vigia Glacial',0,2,1,149,48,149,48,50164,'050715066152020725133340090715224424',60,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9030);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9030,3,1,1,1,1,400,400,4);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9030,900580,392,4400,4400,100,100,0,10000,381929,20,'Cap. Sara Gelo',2,4153,17,21,14,22,14,11,28,26,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900580,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900580 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9030,900581,350,4300,4300,100,100,0,9500,371589,19,'Lia Serra',1,4012,28,17,20,14,13,25,13,19,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900581,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900581 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9030,900582,409,4200,4200,100,100,0,9000,342794,18,'Rosa Sal',3,3537,31,11,17,14,23,22,10,17,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900582,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900582 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9030,900583,259,4100,4100,100,100,0,8500,331485,17,'Helena Leme',3,3380,20,9,24,8,25,24,15,16,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900583,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900583 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9030,900584,427,4300,4300,100,100,0,9500,364969,19,'Tom Brisa',3,3833,17,13,23,15,19,33,13,16,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900584,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900584 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9030,900585,135,4100,4100,100,100,0,8500,328606,17,'Ronan Sal',1,3238,29,11,25,11,12,28,10,15,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900585,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900585 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9030,900586,176,4000,4000,100,100,0,8000,306649,16,'Vera Rio',1,3002,25,14,24,19,13,21,12,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900586,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900586 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900580 WHERE id = 9030 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9030 WHERE conta_id = 9030;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9031,'1a05254f7c93aa9afa420c5ffd3e3b29','bot31@mundo-vivo.local','sem-login-bot','Ten. Erik Muro',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9031,9031,'Muralha Norte',0,2,0,170,31,170,31,38095,'060813037255050626103239070114214021',60,1,0,UNIX_TIMESTAMP(),1,3);
INSERT IGNORE INTO tb_vip (id) VALUES (9031);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9031,2,1,1,1,1,300,300,3);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9031,900600,389,3900,3900,100,100,0,7500,284237,15,'Ten. Erik Muro',2,2705,16,15,11,19,6,11,25,30,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900600,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900600 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9031,900601,334,3600,3600,100,100,0,6000,225347,12,'Kael Névoa',2,1511,24,13,14,11,6,15,26,12,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900601,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900601 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9031,900602,151,3500,3500,100,100,0,5500,208787,11,'Ronan Vento',3,1319,10,12,21,11,21,27,3,12,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900602,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900602 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9031,900603,314,3500,3500,100,100,0,5500,212727,11,'Mirela Âncora',1,1238,31,14,18,9,3,20,13,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900603,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900603 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9031,900604,30,3600,3600,100,100,0,6000,229807,12,'Bjorn Âncora',2,1764,25,16,11,9,8,19,18,15,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900604,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900604 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900600 WHERE id = 9031 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9031 WHERE conta_id = 9031;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9032,'0cbe1ce481ca903c4cc9513141a7e141','bot32@mundo-vivo.local','sem-login-bot','Sgt. Nils Porto',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9032,9032,'Porto Congelado',0,1,0,70,51,70,51,23222,'080218066155060329154038020714164321',56,1,0,UNIX_TIMESTAMP(),1,1);
INSERT IGNORE INTO tb_vip (id) VALUES (9032);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9032,2,0,1,1,0,300,300,1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9032,900620,433,3300,3300,100,100,0,4500,170258,9,'Sgt. Nils Porto',2,1093,14,9,10,18,11,10,16,21,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900620,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900620 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9032,900621,249,3000,3000,100,100,0,3000,110935,6,'Tom Onda',1,480,28,10,9,8,8,15,9,10,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900621,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900621 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9032,900622,327,3200,3200,100,100,0,4000,140172,8,'Vera Vela',3,849,13,12,14,7,18,17,13,11,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900622,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900622 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9032,900623,248,3200,3200,100,100,0,4000,153527,8,'Morgana Vento',3,784,15,11,12,12,21,13,10,11,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900623,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900623 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9032,900624,164,3100,3100,100,100,0,3500,134483,7,'Alice Farol',3,614,15,9,16,10,22,15,8,6,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900624,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900624 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900620 WHERE id = 9032 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9032 WHERE conta_id = 9032;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9033,'67094a762a5a3e1c4397c682510f41ab','bot33@mundo-vivo.local','sem-login-bot','Diego Solano',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9033,9033,'Sol do Sul',1,4,2,353,318,353,318,65364,'060316056757100231153643050112213723',60,1,0,UNIX_TIMESTAMP(),1,3);
INSERT IGNORE INTO tb_vip (id) VALUES (9033);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9033,4,1,1,1,1,500,500,5);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9033,900640,393,5000,5000,100,100,0,13000,507946,26,'Diego Solano',3,7200,16,17,40,16,32,35,12,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900640,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900640 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9033,900641,163,4600,4600,100,100,0,11000,428856,22,'Ronan Névoa',1,4908,33,16,16,15,10,32,20,19,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900641,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900641 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9033,900642,82,4600,4600,100,100,0,11000,420962,22,'Luna Sal',3,4895,21,12,31,10,35,23,13,16,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900642,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900642 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9033,900643,293,4900,4900,100,100,0,12500,491521,25,'Clara Sol',3,6404,22,13,37,11,33,28,19,10,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900643,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900643 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9033,900644,395,4900,4900,100,100,0,12500,490109,25,'Enzo Onda',3,6394,21,15,30,19,27,30,16,15,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900644,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900644 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9033,900645,192,4900,4900,100,100,0,12500,491148,25,'Rui Casco',3,6294,16,13,30,19,32,32,15,16,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900645,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900645 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9033,900646,315,4900,4900,100,100,0,12500,487427,25,'Yuri Âncora',1,6328,40,16,26,14,18,22,21,16,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900646,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900646 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9033,900647,152,4600,4600,100,100,0,11000,425860,22,'Alice Rocha',2,5326,30,16,12,19,15,21,25,23,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900647,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900647 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9033,900648,130,4600,4600,100,100,0,11000,426920,22,'Igor Névoa',2,4971,24,22,13,28,12,11,29,22,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900648,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900648 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900640 WHERE id = 9033 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9033 WHERE conta_id = 9033;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9034,'7a8da1caa5e422544b9604b6889ef4e3','bot34@mundo-vivo.local','sem-login-bot','Luna Areia',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9034,9034,'Areia Quente',1,2,1,384,294,384,294,43496,'030219066355060825103839080813163618',60,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9034);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9034,3,1,1,1,1,400,400,3);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9034,900660,377,4100,4100,100,100,0,8500,324275,17,'Luna Areia',2,3293,27,11,13,18,7,10,21,34,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900660,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900660 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9034,900661,238,3900,3900,100,100,0,7500,282409,15,'Teo Farol',3,2286,15,15,22,15,25,15,12,14,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900661,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900661 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9034,900662,78,4000,4000,100,100,0,8000,304515,16,'Luna Âncora',2,2935,22,20,14,20,15,8,20,18,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900662,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900662 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9034,900663,75,3700,3700,100,100,0,6500,253461,13,'Freya Leme',3,2031,19,7,18,15,32,19,10,5,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900663,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900663 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9034,900664,298,3700,3700,100,100,0,6500,252860,13,'Morgana Porto',1,2108,28,10,17,7,16,21,13,13,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900664,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900664 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9034,900665,202,3700,3700,100,100,0,6500,248785,13,'Teo Baía',2,2138,13,18,14,14,11,12,24,19,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900665,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900665 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9034,900666,407,3800,3800,100,100,0,7000,271208,14,'Pedro Coral',2,2413,22,18,12,17,9,11,23,17,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900666,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900666 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900660 WHERE id = 9034 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9034 WHERE conta_id = 9034;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9035,'4c1624975eb09eeedb2257fcfaaf2899','bot35@mundo-vivo.local','sem-login-bot','Pedro Rio',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9035,9035,'Rio Vermelho',1,1,0,415,311,415,311,32997,'050416056354050630143938060417234621',60,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9035);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9035,2,1,1,1,1,300,300,2);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9035,900680,426,3700,3700,100,100,0,6500,248190,13,'Pedro Rio',3,1944,14,11,24,10,24,23,8,11,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900680,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900680 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9035,900681,40,3400,3400,100,100,0,5000,186508,10,'Bia Leme',2,1422,24,12,8,14,8,5,15,27,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900681,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900681 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9035,900682,176,3300,3300,100,100,0,4500,170670,9,'Ivan Leme',2,1093,20,12,7,13,9,18,14,16,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900682,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900682 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9035,900683,17,3600,3600,100,100,0,6000,233732,12,'Diego Casco',3,1596,13,8,18,11,23,21,15,12,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900683,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900683 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9035,900684,290,3400,3400,100,100,0,5000,194065,10,'Nils Leme',1,1261,18,12,12,12,15,23,7,14,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900684,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900684 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900680 WHERE id = 9035 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9035 WHERE conta_id = 9035;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9036,'022f9b608a3b393812469fda8498dd24','bot36@mundo-vivo.local','sem-login-bot','Cap. Rosa Sul',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9036,9036,'Guarda do Sul',0,3,1,336,286,336,286,53659,'090620047556030132153539050414243724',60,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9036);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9036,3,1,1,1,1,400,400,4);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9036,900700,428,4500,4500,100,100,0,10500,403626,21,'Cap. Rosa Sul',1,4426,31,9,21,24,12,31,6,23,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900700,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900700 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9036,900701,130,4100,4100,100,100,0,8500,333181,17,'Diego Porto',1,3088,36,18,15,11,11,22,19,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900701,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900701 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9036,900702,266,4300,4300,100,100,0,9500,367836,19,'Nina Serra',2,4104,20,22,11,24,12,12,25,23,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900702,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900702 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9036,900703,13,4200,4200,100,100,0,9000,346223,18,'Pedro Leme',3,3326,20,14,25,10,28,23,10,15,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900703,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900703 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9036,900704,65,4100,4100,100,100,0,8500,326691,17,'Sara Areia',1,3366,38,10,16,10,14,34,10,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900704,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900704 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9036,900705,385,4300,4300,100,100,0,9500,362970,19,'Alice Rio',1,3868,23,8,21,13,21,23,16,24,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900705,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900705 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9036,900706,336,4200,4200,100,100,0,9000,350285,18,'Nils Rio',2,3455,23,21,17,18,14,10,22,20,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900706,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900706 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900700 WHERE id = 9036 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9036 WHERE conta_id = 9036;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9037,'13f1d815cfad8ac0c31336dc0db08a2d','bot37@mundo-vivo.local','sem-login-bot','Ten. Hugo Sul',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9037,9037,'Fronteira Sul',0,1,0,424,341,424,341,27608,'050811067353050826153838060119224124',60,1,0,UNIX_TIMESTAMP(),1,1);
INSERT IGNORE INTO tb_vip (id) VALUES (9037);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9037,2,1,1,1,0,300,300,2);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9037,900720,427,3500,3500,100,100,0,5500,205321,11,'Ten. Hugo Sul',2,1521,20,13,11,16,15,5,16,21,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900720,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900720 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9037,900721,130,3300,3300,100,100,0,4500,172671,9,'Sara Gelo',3,863,15,14,19,6,21,15,9,10,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900721,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900721 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9037,900722,28,3400,3400,100,100,0,5000,193111,10,'Luna Sol',2,1341,14,15,14,15,6,15,19,15,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900722,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900722 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9037,900723,301,3300,3300,100,100,0,4500,171723,9,'Paula Baía',1,933,31,10,16,5,10,16,12,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900723,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900723 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9037,900724,235,3300,3300,100,100,0,4500,168001,9,'Teo Casco',2,923,14,10,13,13,11,9,17,22,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900724,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900724 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900720 WHERE id = 9037 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9037 WHERE conta_id = 9037;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9038,'33d4eb829ae4e9e69a4d7cf8adb79bd3','bot38@mundo-vivo.local','sem-login-bot','Jack Poeira',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9038,9038,'Oeste Selvagem',1,5,2,104,308,104,308,70943,'010313076153030726163338070320164219',60,1,0,UNIX_TIMESTAMP(),1,3);
INSERT IGNORE INTO tb_vip (id) VALUES (9038);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9038,4,1,1,1,1,500,500,5);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9038,900740,386,5200,5200,100,100,0,14000,542041,28,'Jack Poeira',2,8245,37,25,13,22,13,18,29,28,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900740,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900740 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9038,900741,130,5100,5100,100,100,0,13500,527358,27,'Freya Maré',2,7445,29,25,22,16,12,12,30,35,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900741,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900741 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9038,900742,32,4800,4800,100,100,0,12000,460973,24,'Sora Maré',3,5811,17,22,19,14,32,32,12,21,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900742,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900742 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9038,900743,30,5000,5000,100,100,0,13000,505382,26,'Nils Areia',1,6979,29,29,25,21,9,32,20,12,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900743,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900743 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9038,900744,275,4800,4800,100,100,0,12000,468820,24,'Igor Porto',3,6062,26,12,21,16,41,31,13,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900744,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900744 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9038,900745,326,5100,5100,100,100,0,13500,528169,27,'Nils Farol',3,7719,28,16,27,19,35,27,15,14,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900745,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900745 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9038,900746,157,5100,5100,100,100,0,13500,521243,27,'Kael Sal',1,7312,37,18,30,15,17,28,19,17,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900746,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900746 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9038,900747,42,4900,4900,100,100,0,12500,487039,25,'Morgana Maré',2,6628,29,22,17,14,19,14,30,28,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900747,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900747 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9038,900748,140,4900,4900,100,100,0,12500,493494,25,'Luna Vento',2,6520,24,27,26,18,14,12,23,29,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900748,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900748 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900740 WHERE id = 9038 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9038 WHERE conta_id = 9038;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9039,'9602d5b48dbd2f7a390e0f3d8df77460','bot39@mundo-vivo.local','sem-login-bot','Clara Ocidente',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9039,9039,'Pôr do Sol',1,2,1,81,290,81,290,47894,'030714057560050731123638070715204022',60,1,0,UNIX_TIMESTAMP(),1,2);
INSERT IGNORE INTO tb_vip (id) VALUES (9039);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9039,3,1,1,1,1,400,400,3);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9039,900760,423,4300,4300,100,100,0,9500,371856,19,'Clara Ocidente',3,4081,20,8,19,12,30,25,22,13,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900760,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900760 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9039,900761,393,4000,4000,100,100,0,8000,301098,16,'Kael Gelo',2,2929,30,19,17,12,11,10,16,22,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900761,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900761 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9039,900762,361,3900,3900,100,100,0,7500,290846,15,'Marco Brisa',1,2660,29,11,22,12,13,24,11,11,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900762,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900762 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9039,900763,167,4200,4200,100,100,0,9000,352928,18,'Rui Névoa',2,3693,28,25,12,16,7,14,19,24,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900763,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900763 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9039,900764,388,4100,4100,100,100,0,8500,334140,17,'Freya Rocha',3,2897,24,10,19,11,26,27,15,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900764,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900764 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9039,900765,81,3900,3900,100,100,0,7500,284979,15,'Bjorn Coral',1,2296,29,15,25,14,11,14,16,9,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900765,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900765 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9039,900766,215,4000,4000,100,100,0,8000,304806,16,'Bia Coral',1,2771,29,13,19,10,13,26,14,13,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900766,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900766 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900760 WHERE id = 9039 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9039 WHERE conta_id = 9039;
INSERT IGNORE INTO tb_conta (conta_id,id_encrip,email,senha,nome,ativacao,beta) VALUES (9040,'f79316b7c82d4a0707e94ed75103f253','bot40@mundo-vivo.local','sem-login-bot','Cap. Vera Oeste',NULL,1);
INSERT IGNORE INTO tb_usuarios (id,conta_id,tripulacao,faccao,reputacao,reputacao_mensal,x,y,res_x,res_y,berries,bandeira,progress,mar_visivel,protecao_pvp,ultimo_logon,is_bot,bot_ritmo) VALUES (9040,9040,'Última Fronteir',0,3,2,127,329,127,329,58732,'060220066757010825133844050320164324',60,1,0,UNIX_TIMESTAMP(),1,3);
INSERT IGNORE INTO tb_vip (id) VALUES (9040);
INSERT IGNORE INTO tb_usuario_navio (id,cod_navio,cod_casco,cod_leme,cod_velas,cod_canhao,hp,hp_max,lvl) VALUES (9040,3,1,1,1,1,400,400,4);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9040,900780,429,4700,4700,100,100,0,11500,453085,23,'Cap. Vera Oeste',1,5292,32,17,26,11,13,35,11,20,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900780,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900780 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9040,900781,225,4500,4500,100,100,0,10500,410926,21,'Bruno Rocha',2,4774,15,19,7,23,9,19,33,32,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900781,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900781 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9040,900782,90,4500,4500,100,100,0,10500,409924,21,'Bjorn Gelo',2,4885,25,19,14,20,14,15,20,30,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900782,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900782 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9040,900783,71,4600,4600,100,100,0,11000,430407,22,'Gabi Farol',3,5233,19,8,33,20,33,29,8,11,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900783,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900783 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9040,900784,127,4600,4600,100,100,0,11000,433294,22,'Bruno Sal',2,5217,22,27,8,22,10,15,30,27,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900784,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900784 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9040,900785,148,4600,4600,100,100,0,11000,431225,22,'Morgana Vela',1,5316,38,16,17,14,14,31,12,19,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900785,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900785 AND cod_skil=1);
INSERT IGNORE INTO tb_personagens (id,cod,img,hp,hp_max,mp,mp_max,xp,xp_max,fama_ameaca,lvl,nome,classe,classe_score,atk,def,agl,res,pre,dex,con,vit,pts,tatic_a,tatic_d,tatic_p) VALUES (9040,900786,70,4400,4400,100,100,0,10000,392484,20,'Ivan Rocha',1,4155,30,16,17,13,23,29,14,11,0,'0','0','0');
INSERT INTO tb_personagens_skil (cod,cod_skil,tipo,nome,descricao,icon) SELECT 900786,1,1,'Soco','Tenta acerta um soco no oponente.',1 WHERE NOT EXISTS (SELECT 1 FROM tb_personagens_skil WHERE cod=900786 AND cod_skil=1);
UPDATE tb_usuarios SET cod_personagem = 900780 WHERE id = 9040 AND (cod_personagem IS NULL OR cod_personagem = 0);
UPDATE tb_conta SET tripulacao_id = 9040 WHERE conta_id = 9040;

SET FOREIGN_KEY_CHECKS=1;

-- 17. Skypea (Ilha do Ceu), ilha 48 na Grand Line.
-- Skypea (Ilha do Ceu), ilha 48, coordenada 386,227, Grand Line.
-- Idempotente; nao toca conta/tripulacao/progresso.
INSERT IGNORE INTO tb_mapa (x,y,navegavel,ilha,tipo_vento,dir_vento,tipo_corrente,dir_corrente,mar,nevoa,damage,tele,tele_x,tele_y,zona) VALUES (386,227,1,48,0,0,0,0,5,0,0,0,0,0,3);
INSERT IGNORE INTO tb_ilha_mod (ilha,`mod`,mod_venda) VALUES (48,1,0.8);
INSERT IGNORE INTO tb_missoes (cod_missao,respectiva,faccao,nome,descricao,descricao_2,descricao_3,recompensa_xp,recompensa_berries,requisito_lvl,requisito_missao,duracao,img) VALUES
(177,NULL,3,'Skypea: Sacerdotes de Enel','Os anjos de Skypea pedem ajuda: os sacerdotes de Enel aterrorizam a Ilha do Ceu. Enfrente-os e traga paz para o ceu.','De boa fe: proteja os anjos e derrote os sacerdotes sem machucar inocentes.','De ma fe: tome o ouro de Shandora a forca.',700,34000,34,0,300,67),
(178,NULL,3,'Skypea: Julgamento Divino','Os anjos de Skypea pedem ajuda: o julgamento de Enel cai sobre quem quebra as regras do ceu.','De boa fe: proteja os anjos do julgamento.','De ma fe: imponha seu proprio julgamento.',700,34000,34,0,300,67),
(179,NULL,3,'Skypea: Guerreiros Shandia','A guerra entre anjos e Shandia ameaca a Ilha do Ceu. Intervenha.','De boa fe: busque a paz entre os povos do ceu.','De ma fe: vença os dois lados e fique com a terra.',700,34000,34,0,300,67),
(180,NULL,3,'Skypea: O Sino Dourado','Dizem que o sino dourado de Shandora esta escondido nas nuvens. Encontre-o.','De boa fe: toque o sino para encerrar a guerra.','De ma fe: fique com o ouro do sino.',700,35000,35,0,300,67),
(181,NULL,3,'Skypea: Ira do Deus','Enel ameaca destruir Skypea com o Raigo. Impeca o deus louco.','De boa fe: salve a Ilha do Ceu da destruicao.','De ma fe: tome o lugar de Enel como deus.',700,35000,35,0,300,67),
(182,NULL,3,'Skypea: Enel, o Deus do Trovao','O confronto final: Enel, o Deus de Skypea, espera no topo das nuvens.','De boa fe: derrote Enel e liberte Skypea.','De ma fe: derrote Enel e reine sobre o ceu.',700,35000,35,0,300,67);
INSERT IGNORE INTO tb_ilha_missoes (ilha,cod_missao) VALUES (48,177),(48,178),(48,179),(48,180),(48,181),(48,182);
INSERT IGNORE INTO tb_ilha_itens (ilha,cod_item,tipo_item) SELECT 48,cod_item,tipo_item FROM tb_ilha_itens WHERE ilha=38;
INSERT IGNORE INTO tb_ilha_personagens (ilha,img) VALUES (48,67),(48,59),(48,60),(48,159),(48,181),(48,202),(48,278),(48,300),(48,307),(48,314),(48,322),(48,330);

-- 18. Expansao Novo Mundo + itens de campanha a venda (2026-12-13).
-- Ilhas 49-55 (Novo Mundo), 56 Jaya, 57 Amazon Lily, 58 Marineford;
-- Laugh Tail (47) com missoes proprias. Idempotente; nao toca conta/progresso.
ALTER TABLE tb_usuarios ADD COLUMN IF NOT EXISTS campanha_novo_mundo INT UNSIGNED DEFAULT NULL;
INSERT INTO tb_item_reagents (cod_reagent,img,nome,descricao,mergulho,zona,mining,madeira,preco,method,img_format) VALUES (208,327,'Mapa do Novo Mundo','Utilize este item para iniciar a campanha do Novo Mundo.',0,0,0,0,10000,'iniciar_campanha_novo_mundo','jpg') ON DUPLICATE KEY UPDATE preco=10000, method='iniciar_campanha_novo_mundo';
UPDATE tb_item_reagents SET preco=10000 WHERE cod_reagent IN (166,201);
-- Itens de campanha a venda: Enies Lobby em Water 7 (40), Impel Down em Sabaody (42), Novo Mundo em Punk Hazard (44). Mercado > Materiais.
INSERT IGNORE INTO tb_ilha_itens (ilha,cod_item,tipo_item) VALUES (40,201,15),(42,166,15),(44,208,15);
INSERT IGNORE INTO tb_mapa (x,y,navegavel,ilha,tipo_vento,dir_vento,tipo_corrente,dir_corrente,mar,nevoa,damage,tele,tele_x,tele_y,zona) VALUES (13,178,1,49,0,0,0,0,6,0,0,0,0,0,8);
INSERT IGNORE INTO tb_ilha_mod (ilha,`mod`,mod_venda) VALUES (49,1,0.8);
INSERT IGNORE INTO tb_ilha_recurso (ilha,recurso_0,recurso_1,recurso_2,recurso_gerado) VALUES (49,10000,5000,2000,1);
INSERT IGNORE INTO tb_ilha_itens (ilha,cod_item,tipo_item) SELECT 49,cod_item,tipo_item FROM tb_ilha_itens WHERE ilha=44;
INSERT IGNORE INTO tb_ilha_personagens (ilha,img) VALUES (49,22),(49,76),(49,92),(49,105),(49,116),(49,147),(49,150),(49,173),(49,187),(49,188);
INSERT IGNORE INTO tb_mapa (x,y,navegavel,ilha,tipo_vento,dir_vento,tipo_corrente,dir_corrente,mar,nevoa,damage,tele,tele_x,tele_y,zona) VALUES (49,148,1,50,0,0,0,0,6,0,0,0,0,0,8);
INSERT IGNORE INTO tb_ilha_mod (ilha,`mod`,mod_venda) VALUES (50,1,0.8);
INSERT IGNORE INTO tb_ilha_recurso (ilha,recurso_0,recurso_1,recurso_2,recurso_gerado) VALUES (50,10000,5000,2000,2);
INSERT IGNORE INTO tb_ilha_itens (ilha,cod_item,tipo_item) SELECT 50,cod_item,tipo_item FROM tb_ilha_itens WHERE ilha=44;
INSERT IGNORE INTO tb_ilha_personagens (ilha,img) VALUES (50,23),(50,85),(50,186),(50,219),(50,220),(50,221),(50,222),(50,226),(50,227),(50,237),(50,243),(50,253),(50,254),(50,258),(50,259),(50,260),(50,261),(50,265),(50,266),(50,267),(50,360),(50,409);
INSERT IGNORE INTO tb_mapa (x,y,navegavel,ilha,tipo_vento,dir_vento,tipo_corrente,dir_corrente,mar,nevoa,damage,tele,tele_x,tele_y,zona) VALUES (62,184,1,51,0,0,0,0,6,0,0,0,0,0,8);
INSERT IGNORE INTO tb_ilha_mod (ilha,`mod`,mod_venda) VALUES (51,1,0.8);
INSERT IGNORE INTO tb_ilha_recurso (ilha,recurso_0,recurso_1,recurso_2,recurso_gerado) VALUES (51,10000,5000,2000,0);
INSERT IGNORE INTO tb_ilha_itens (ilha,cod_item,tipo_item) SELECT 51,cod_item,tipo_item FROM tb_ilha_itens WHERE ilha=44;
INSERT IGNORE INTO tb_ilha_personagens (ilha,img) VALUES (51,85),(51,190),(51,243),(51,377);
INSERT IGNORE INTO tb_mapa (x,y,navegavel,ilha,tipo_vento,dir_vento,tipo_corrente,dir_corrente,mar,nevoa,damage,tele,tele_x,tele_y,zona) VALUES (74,194,1,52,0,0,0,0,6,0,0,0,0,0,8);
INSERT IGNORE INTO tb_ilha_mod (ilha,`mod`,mod_venda) VALUES (52,1,0.8);
INSERT IGNORE INTO tb_ilha_recurso (ilha,recurso_0,recurso_1,recurso_2,recurso_gerado) VALUES (52,10000,5000,2000,1);
INSERT IGNORE INTO tb_ilha_itens (ilha,cod_item,tipo_item) SELECT 52,cod_item,tipo_item FROM tb_ilha_itens WHERE ilha=44;
INSERT IGNORE INTO tb_ilha_personagens (ilha,img) VALUES (52,180),(52,270),(52,272),(52,352),(52,353),(52,368),(52,377);
INSERT IGNORE INTO tb_mapa (x,y,navegavel,ilha,tipo_vento,dir_vento,tipo_corrente,dir_corrente,mar,nevoa,damage,tele,tele_x,tele_y,zona) VALUES (34,216,1,53,0,0,0,0,6,0,0,0,0,0,8);
INSERT IGNORE INTO tb_ilha_mod (ilha,`mod`,mod_venda) VALUES (53,1,0.8);
INSERT IGNORE INTO tb_ilha_recurso (ilha,recurso_0,recurso_1,recurso_2,recurso_gerado) VALUES (53,10000,5000,2000,2);
INSERT IGNORE INTO tb_ilha_itens (ilha,cod_item,tipo_item) SELECT 53,cod_item,tipo_item FROM tb_ilha_itens WHERE ilha=44;
INSERT IGNORE INTO tb_ilha_personagens (ilha,img) VALUES (53,223),(53,369),(53,370),(53,371),(53,372),(53,373),(53,374),(53,375),(53,376),(53,404),(53,405),(53,406),(53,407),(53,408),(53,295);
INSERT IGNORE INTO tb_mapa (x,y,navegavel,ilha,tipo_vento,dir_vento,tipo_corrente,dir_corrente,mar,nevoa,damage,tele,tele_x,tele_y,zona) VALUES (15,227,1,54,0,0,0,0,6,0,0,0,0,0,8);
INSERT IGNORE INTO tb_ilha_mod (ilha,`mod`,mod_venda) VALUES (54,1,0.8);
INSERT IGNORE INTO tb_ilha_recurso (ilha,recurso_0,recurso_1,recurso_2,recurso_gerado) VALUES (54,10000,5000,2000,0);
INSERT IGNORE INTO tb_ilha_itens (ilha,cod_item,tipo_item) SELECT 54,cod_item,tipo_item FROM tb_ilha_itens WHERE ilha=44;
INSERT IGNORE INTO tb_ilha_personagens (ilha,img) VALUES (54,378),(54,379),(54,380),(54,381),(54,382),(54,383),(54,384),(54,385),(54,386),(54,394),(54,395),(54,396),(54,397),(54,398),(54,399);
INSERT IGNORE INTO tb_mapa (x,y,navegavel,ilha,tipo_vento,dir_vento,tipo_corrente,dir_corrente,mar,nevoa,damage,tele,tele_x,tele_y,zona) VALUES (13,150,1,55,0,0,0,0,6,0,0,0,0,0,8);
INSERT IGNORE INTO tb_ilha_mod (ilha,`mod`,mod_venda) VALUES (55,1,0.8);
INSERT IGNORE INTO tb_ilha_recurso (ilha,recurso_0,recurso_1,recurso_2,recurso_gerado) VALUES (55,10000,5000,2000,1);
INSERT IGNORE INTO tb_ilha_itens (ilha,cod_item,tipo_item) SELECT 55,cod_item,tipo_item FROM tb_ilha_itens WHERE ilha=44;
INSERT IGNORE INTO tb_ilha_personagens (ilha,img) VALUES (55,243),(55,354),(55,356),(55,387),(55,388),(55,389),(55,390),(55,391),(55,392),(55,393),(55,418),(55,419),(55,420);
INSERT IGNORE INTO tb_mapa (x,y,navegavel,ilha,tipo_vento,dir_vento,tipo_corrente,dir_corrente,mar,nevoa,damage,tele,tele_x,tele_y,zona) VALUES (362,246,1,56,0,0,0,0,5,0,0,0,0,0,3);
INSERT IGNORE INTO tb_ilha_mod (ilha,`mod`,mod_venda) VALUES (56,1,0.8);
INSERT IGNORE INTO tb_ilha_recurso (ilha,recurso_0,recurso_1,recurso_2,recurso_gerado) VALUES (56,10000,5000,2000,2);
INSERT IGNORE INTO tb_ilha_itens (ilha,cod_item,tipo_item) SELECT 56,cod_item,tipo_item FROM tb_ilha_itens WHERE ilha=37;
INSERT IGNORE INTO tb_ilha_personagens (ilha,img) VALUES (56,51),(56,59),(56,65),(56,189),(56,311);
INSERT IGNORE INTO tb_mapa (x,y,navegavel,ilha,tipo_vento,dir_vento,tipo_corrente,dir_corrente,mar,nevoa,damage,tele,tele_x,tele_y,zona) VALUES (395,260,1,57,0,0,0,0,7,0,0,0,0,0,5);
INSERT IGNORE INTO tb_ilha_mod (ilha,`mod`,mod_venda) VALUES (57,1,0.8);
INSERT IGNORE INTO tb_ilha_recurso (ilha,recurso_0,recurso_1,recurso_2,recurso_gerado) VALUES (57,10000,5000,2000,0);
INSERT IGNORE INTO tb_ilha_itens (ilha,cod_item,tipo_item) SELECT 57,cod_item,tipo_item FROM tb_ilha_itens WHERE ilha=42;
INSERT IGNORE INTO tb_ilha_personagens (ilha,img) VALUES (57,17),(57,195),(57,196);
INSERT IGNORE INTO tb_mapa (x,y,navegavel,ilha,tipo_vento,dir_vento,tipo_corrente,dir_corrente,mar,nevoa,damage,tele,tele_x,tele_y,zona) VALUES (425,152,1,58,0,0,0,0,5,0,0,0,0,0,3);
INSERT IGNORE INTO tb_ilha_mod (ilha,`mod`,mod_venda) VALUES (58,1,0.8);
INSERT IGNORE INTO tb_ilha_recurso (ilha,recurso_0,recurso_1,recurso_2,recurso_gerado) VALUES (58,10000,5000,2000,1);
INSERT IGNORE INTO tb_ilha_itens (ilha,cod_item,tipo_item) SELECT 58,cod_item,tipo_item FROM tb_ilha_itens WHERE ilha=42;
INSERT IGNORE INTO tb_ilha_personagens (ilha,img) VALUES (58,52),(58,53),(58,54),(58,56),(58,109),(58,222),(58,274),(58,275);
INSERT IGNORE INTO tb_ilha_profissoes (ilha,profissao,profissao_lvl_max) SELECT i.ilha,p.profissao,p.profissao_lvl_max FROM (SELECT 49 AS ilha UNION SELECT 50 UNION SELECT 51 UNION SELECT 52 UNION SELECT 53 UNION SELECT 54 UNION SELECT 55 UNION SELECT 56 UNION SELECT 57 UNION SELECT 58) i JOIN tb_ilha_profissoes p ON p.ilha=44;
INSERT IGNORE INTO tb_missoes (cod_missao,respectiva,faccao,nome,descricao,descricao_2,descricao_3,recompensa_xp,recompensa_berries,requisito_lvl,requisito_missao,duracao,img) VALUES
(183,NULL,3,'Ilha dos Homens-Peixe: Descida ao fundo do mar','O revestimento aguenta a pressao: desca 10 mil metros ate a Ilha dos Homens-Peixe.','De boa fe: ajude o povo de Ilha dos Homens-Peixe.','De ma fe: imponha sua vontade em Ilha dos Homens-Peixe.',2500,52000,50,0,300,92),
(184,NULL,3,'Ilha dos Homens-Peixe: A praca Gyoncorde','Os Novos Piratas Homens-Peixe ocupam a praca. Liberte os refens.','De boa fe: ajude o povo de Ilha dos Homens-Peixe.','De ma fe: imponha sua vontade em Ilha dos Homens-Peixe.',2500,52000,50,0,300,92),
(185,NULL,3,'Ilha dos Homens-Peixe: O Distrito dos Homens-Peixe','Vander Decken persegue a princesa Shirahoshi. Intervenha.','De boa fe: ajude o povo de Ilha dos Homens-Peixe.','De ma fe: imponha sua vontade em Ilha dos Homens-Peixe.',2500,52000,50,0,300,92),
(186,NULL,3,'Ilha dos Homens-Peixe: A fabrica de Energy Steroids','Destrua a fabrica das drogas que fortalecem Hody e seus oficiais.','De boa fe: ajude o povo de Ilha dos Homens-Peixe.','De ma fe: imponha sua vontade em Ilha dos Homens-Peixe.',2500,52000,50,0,300,92),
(187,NULL,3,'Ilha dos Homens-Peixe: O navio Noah','A arca Noah ameaca cair sobre a ilha. Impeca a catastrofe.','De boa fe: ajude o povo de Ilha dos Homens-Peixe.','De ma fe: imponha sua vontade em Ilha dos Homens-Peixe.',2500,52000,50,0,300,92),
(188,NULL,3,'Ilha dos Homens-Peixe: Hody Jones','O confronto final contra Hody Jones pelo futuro da ilha.','De boa fe: ajude o povo de Ilha dos Homens-Peixe.','De ma fe: imponha sua vontade em Ilha dos Homens-Peixe.',2500,52000,50,0,300,92),
(189,NULL,3,'Dressrosa: O reino dos brinquedos','Dressrosa parece um paraiso, mas os brinquedos escondem um segredo sombrio.','De boa fe: ajude o povo de Dressrosa.','De ma fe: imponha sua vontade em Dressrosa.',2600,54000,51,0,300,23),
(190,NULL,3,'Dressrosa: O Coliseu Corrida','Lute no Coliseu Corrida pelo premio oferecido pela Familia Donquixote.','De boa fe: ajude o povo de Dressrosa.','De ma fe: imponha sua vontade em Dressrosa.',2600,54000,51,0,300,23),
(191,NULL,3,'Dressrosa: A fabrica SMILE','Encontre e destrua a fabrica subterranea de SMILEs.','De boa fe: ajude o povo de Dressrosa.','De ma fe: imponha sua vontade em Dressrosa.',2600,54000,51,0,300,23),
(192,NULL,3,'Dressrosa: Os Tontatta','Ajude os anoes Tontatta a libertar a princesa Mansherry.','De boa fe: ajude o povo de Dressrosa.','De ma fe: imponha sua vontade em Dressrosa.',2600,54000,51,0,300,23),
(193,NULL,3,'Dressrosa: A Gaiola de Passaros','Doflamingo fecha Dressrosa numa gaiola de fios. Sobreviva e revide.','De boa fe: ajude o povo de Dressrosa.','De ma fe: imponha sua vontade em Dressrosa.',2600,54000,51,0,300,23),
(194,NULL,3,'Dressrosa: Doflamingo, o Demonio Celestial','O confronto final contra Donquixote Doflamingo.','De boa fe: ajude o povo de Dressrosa.','De ma fe: imponha sua vontade em Dressrosa.',2600,54000,51,0,300,23),
(195,NULL,3,'Zou: Nas costas de Zunesha','Escale a perna do elefante gigante Zunesha ate a cidade de Mokomo.','De boa fe: ajude o povo de Zou.','De ma fe: imponha sua vontade em Zou.',2700,56000,52,0,300,377),
(196,NULL,3,'Zou: A tribo Mink','Os Minks recebem voce com desconfiança apos o ataque recente. Prove seu valor.','De boa fe: ajude o povo de Zou.','De ma fe: imponha sua vontade em Zou.',2700,56000,52,0,300,377),
(197,NULL,3,'Zou: A floresta da baleia','Explore a floresta proibida e o Road Poneglyph guardado pelos Minks.','De boa fe: ajude o povo de Zou.','De ma fe: imponha sua vontade em Zou.',2700,56000,52,0,300,377),
(198,NULL,3,'Zou: O ataque de Jack','As marcas da destruicao de Jack ainda fumegam. Ajude na reconstrucao.','De boa fe: ajude o povo de Zou.','De ma fe: imponha sua vontade em Zou.',2700,56000,52,0,300,377),
(199,NULL,3,'Zou: A lua cheia','Sob a lua cheia, os Minks despertam a forma Sulong. Treine com eles.','De boa fe: ajude o povo de Zou.','De ma fe: imponha sua vontade em Zou.',2700,56000,52,0,300,377),
(200,NULL,3,'Zou: O juramento de Zou','Sele a alianca com os Minks antes de partir.','De boa fe: ajude o povo de Zou.','De ma fe: imponha sua vontade em Zou.',2700,56000,52,0,300,377),
(201,NULL,3,'Whole Cake Island: O territorio da Big Mom','Entre nas aguas de Totto Land sem ser detectado pelos navios de xadrez.','De boa fe: ajude o povo de Whole Cake Island.','De ma fe: imponha sua vontade em Whole Cake Island.',2800,58000,53,0,300,368),
(202,NULL,3,'Whole Cake Island: A floresta da seducao','Atravesse a floresta viva de Whole Cake e seus homies.','De boa fe: ajude o povo de Whole Cake Island.','De ma fe: imponha sua vontade em Whole Cake Island.',2800,58000,53,0,300,368),
(203,NULL,3,'Whole Cake Island: O castelo de bolo','Infiltre-se no castelo da Big Mom durante os preparativos do casamento.','De boa fe: ajude o povo de Whole Cake Island.','De ma fe: imponha sua vontade em Whole Cake Island.',2800,58000,53,0,300,368),
(204,NULL,3,'Whole Cake Island: Katakuri, o invencivel','Charlotte Katakuri guarda o caminho. Ninguem jamais o derrotou.','De boa fe: ajude o povo de Whole Cake Island.','De ma fe: imponha sua vontade em Whole Cake Island.',2800,58000,53,0,300,368),
(205,NULL,3,'Whole Cake Island: A festa do cha','O casamento vira uma armadilha. Sobreviva a furia dos Piratas da Big Mom.','De boa fe: ajude o povo de Whole Cake Island.','De ma fe: imponha sua vontade em Whole Cake Island.',2800,58000,53,0,300,368),
(206,NULL,3,'Whole Cake Island: Big Mom','O confronto final contra Charlotte Linlin, a Big Mom.','De boa fe: ajude o povo de Whole Cake Island.','De ma fe: imponha sua vontade em Whole Cake Island.',2800,58000,53,0,300,368),
(207,NULL,3,'Wano: A cachoeira de Wano','Suba a cachoeira que protege o pais fechado de Wano.','De boa fe: ajude o povo de Wano.','De ma fe: imponha sua vontade em Wano.',2900,60000,54,0,300,295),
(208,NULL,3,'Wano: A capital das flores','Sob disfarce, investigue o xogunato de Orochi na Capital das Flores.','De boa fe: ajude o povo de Wano.','De ma fe: imponha sua vontade em Wano.',2900,60000,54,0,300,295),
(209,NULL,3,'Wano: A prisao de Udon','Liberte os prisioneiros de Udon e reuna forcas para o ataque.','De boa fe: ajude o povo de Wano.','De ma fe: imponha sua vontade em Wano.',2900,60000,54,0,300,295),
(210,NULL,3,'Wano: Onigashima','A noite do festival de fogo: invada Onigashima com a alianca ninja-pirata-mink-samurai.','De boa fe: ajude o povo de Wano.','De ma fe: imponha sua vontade em Wano.',2900,60000,54,0,300,295),
(211,NULL,3,'Wano: Os Tobiroppo','Os seis Tobiroppo e as calamidades guardam Kaido. Abra caminho.','De boa fe: ajude o povo de Wano.','De ma fe: imponha sua vontade em Wano.',2900,60000,54,0,300,295),
(212,NULL,3,'Wano: Kaido, a Criatura Mais Forte','O confronto final contra Kaido no topo de Onigashima.','De boa fe: ajude o povo de Wano.','De ma fe: imponha sua vontade em Wano.',2900,60000,54,0,300,295),
(213,NULL,3,'Egghead: A ilha do futuro','Egghead, a ilha de Vegapunk, flutua entre tecnologia impossivel.','De boa fe: ajude o povo de Egghead.','De ma fe: imponha sua vontade em Egghead.',3000,62000,55,0,300,386),
(214,NULL,3,'Egghead: Os satelites de Vegapunk','Conheca Shaka, Lilith, Edison, Pythagoras, Atlas e York.','De boa fe: ajude o povo de Egghead.','De ma fe: imponha sua vontade em Egghead.',3000,62000,55,0,300,386),
(215,NULL,3,'Egghead: O cerco da Marinha','Uma frota da Marinha cerca Egghead. Prepare a fuga.','De boa fe: ajude o povo de Egghead.','De ma fe: imponha sua vontade em Egghead.',3000,62000,55,0,300,386),
(216,NULL,3,'Egghead: Os Seraphins','S-Hawk, S-Snake, S-Shark e S-Bear atacam sem piedade.','De boa fe: ajude o povo de Egghead.','De ma fe: imponha sua vontade em Egghead.',3000,62000,55,0,300,386),
(217,NULL,3,'Egghead: Lucci despertado','Rob Lucci retorna com o despertar da sua Akuma no Mi.','De boa fe: ajude o povo de Egghead.','De ma fe: imponha sua vontade em Egghead.',3000,62000,55,0,300,386),
(218,NULL,3,'Egghead: Saturn, o Gorosei','Jaygarcia Saturn desce a Egghead. Sobreviva ao Gorosei.','De boa fe: ajude o povo de Egghead.','De ma fe: imponha sua vontade em Egghead.',3000,62000,55,0,300,386),
(219,NULL,3,'Elbaf: A terra dos gigantes','Elbaf, a ilha dos gigantes, surge no horizonte do Novo Mundo.','De boa fe: ajude o povo de Elbaf.','De ma fe: imponha sua vontade em Elbaf.',3100,64000,56,0,300,387),
(220,NULL,3,'Elbaf: A aldeia dos guerreiros','Os gigantes testam sua forca e sua honra em banquete e combate.','De boa fe: ajude o povo de Elbaf.','De ma fe: imponha sua vontade em Elbaf.',3100,64000,56,0,300,387),
(221,NULL,3,'Elbaf: O principe acorrentado','Loki, o principe amaldicoado, esta preso nas raizes da arvore do mundo.','De boa fe: ajude o povo de Elbaf.','De ma fe: imponha sua vontade em Elbaf.',3100,64000,56,0,300,387),
(222,NULL,3,'Elbaf: Os Cavaleiros de Deus','Gunko e Shamrock chegam a Elbaf com ordens do Governo Mundial.','De boa fe: ajude o povo de Elbaf.','De ma fe: imponha sua vontade em Elbaf.',3100,64000,56,0,300,387),
(223,NULL,3,'Elbaf: A biblioteca de Saul','Jaguar D. Saul guarda os livros de Ohara em Elbaf. Proteja o conhecimento.','De boa fe: ajude o povo de Elbaf.','De ma fe: imponha sua vontade em Elbaf.',3100,64000,56,0,300,387),
(224,NULL,3,'Elbaf: Loki','O confronto final contra Loki, o Principe Amaldicoado de Elbaf.','De boa fe: ajude o povo de Elbaf.','De ma fe: imponha sua vontade em Elbaf.',3100,64000,56,0,300,387),
(225,NULL,3,'Jaya: Mock Town','A cidade dos piratas que nao sonham: Mock Town recebe voce com risadas.','De boa fe: ajude o povo de Jaya.','De ma fe: imponha sua vontade em Jaya.',700,17000,34,0,300,51),
(226,NULL,3,'Jaya: Os sonhos nao morrem','Bellamy zomba de quem busca a Ilha do Ceu. Mostre o contrario.','De boa fe: ajude o povo de Jaya.','De ma fe: imponha sua vontade em Jaya.',700,17000,34,0,300,51),
(227,NULL,3,'Jaya: A alianca Saruyama','Montblanc Cricket e a alianca Saruyama conhecem o caminho para o ceu.','De boa fe: ajude o povo de Jaya.','De ma fe: imponha sua vontade em Jaya.',700,17000,34,0,300,51),
(228,NULL,3,'Jaya: O passaro do sul','Capture um passaro do sul para apontar a corrente ascendente.','De boa fe: ajude o povo de Jaya.','De ma fe: imponha sua vontade em Jaya.',700,17000,34,0,300,51),
(229,NULL,3,'Jaya: A corrente ascendente','O Knock Up Stream esta prestes a explodir. Prepare o navio.','De boa fe: ajude o povo de Jaya.','De ma fe: imponha sua vontade em Jaya.',700,17000,34,0,300,51),
(230,NULL,3,'Jaya: Bellamy, a Hiena','O confronto final contra Bellamy em Mock Town.','De boa fe: ajude o povo de Jaya.','De ma fe: imponha sua vontade em Jaya.',700,17000,34,0,300,51),
(231,NULL,3,'Amazon Lily: A ilha das mulheres','Amazon Lily, no Calm Belt, e proibida para homens.','De boa fe: ajude o povo de Amazon Lily.','De ma fe: imponha sua vontade em Amazon Lily.',700,21000,40,0,300,17),
(232,NULL,3,'Amazon Lily: As Kuja','As guerreiras Kuja e o Haki da observacao guardam a ilha.','De boa fe: ajude o povo de Amazon Lily.','De ma fe: imponha sua vontade em Amazon Lily.',700,21000,40,0,300,17),
(233,NULL,3,'Amazon Lily: A arena','Sobreviva a arena das Kuja diante da Imperatriz Pirata.','De boa fe: ajude o povo de Amazon Lily.','De ma fe: imponha sua vontade em Amazon Lily.',700,21000,40,0,300,17),
(234,NULL,3,'Amazon Lily: As irmas Gorgona','Boa Marigold e Boa Sandersonia defendem o segredo das costas.','De boa fe: ajude o povo de Amazon Lily.','De ma fe: imponha sua vontade em Amazon Lily.',700,21000,40,0,300,17),
(235,NULL,3,'Amazon Lily: O banquete','Conquiste o respeito das Kuja no banquete de Amazon Lily.','De boa fe: ajude o povo de Amazon Lily.','De ma fe: imponha sua vontade em Amazon Lily.',700,21000,40,0,300,17),
(236,NULL,3,'Amazon Lily: Boa Hancock','O confronto final contra Boa Hancock, a Imperatriz Pirata.','De boa fe: ajude o povo de Amazon Lily.','De ma fe: imponha sua vontade em Amazon Lily.',700,21000,40,0,300,17),
(237,NULL,3,'Marineford: O quartel-general','Marineford, o coracao da Marinha, ergue-se diante de voce.','De boa fe: ajude o povo de Marineford.','De ma fe: imponha sua vontade em Marineford.',700,23000,44,0,300,53),
(238,NULL,3,'Marineford: A praca da execucao','A praca onde a guerra estourou ainda guarda suas cicatrizes.','De boa fe: ajude o povo de Marineford.','De ma fe: imponha sua vontade em Marineford.',700,23000,44,0,300,53),
(239,NULL,3,'Marineford: Os vice-almirantes','Vice-almirantes patrulham as docas de Marineford.','De boa fe: ajude o povo de Marineford.','De ma fe: imponha sua vontade em Marineford.',700,23000,44,0,300,53),
(240,NULL,3,'Marineford: O gelo e a luz','Aokiji e Kizaru sao lendas vivas deste quartel.','De boa fe: ajude o povo de Marineford.','De ma fe: imponha sua vontade em Marineford.',700,23000,44,0,300,53),
(241,NULL,3,'Marineford: A baia congelada','Atravesse a baia onde o mar virou gelo e magma.','De boa fe: ajude o povo de Marineford.','De ma fe: imponha sua vontade em Marineford.',700,23000,44,0,300,53),
(242,NULL,3,'Marineford: Akainu','O confronto final contra Akainu, o Almirante Magma.','De boa fe: ajude o povo de Marineford.','De ma fe: imponha sua vontade em Marineford.',700,23000,44,0,300,53),
(243,NULL,3,'Laugh Tail: A ultima ilha','Laugh Tail, a ilha final da Grand Line, enfim ao alcance.','De boa fe: honre a jornada ate Laugh Tail.','De ma fe: tome o tesouro a forca.',3200,66000,57,0,300,78),
(244,NULL,3,'Laugh Tail: O tesouro de Joy Boy','O tesouro deixado por Joy Boy aguarda quem chegou ate aqui.','De boa fe: honre a jornada ate Laugh Tail.','De ma fe: tome o tesouro a forca.',3200,66000,57,0,300,78),
(245,NULL,3,'Laugh Tail: Os ecos de Roger','Os ecos da tripulacao do Rei dos Piratas ecoam pela ilha.','De boa fe: honre a jornada ate Laugh Tail.','De ma fe: tome o tesouro a forca.',3200,66000,57,0,300,78),
(246,NULL,3,'Laugh Tail: O seculo perdido','A verdade do Seculo Perdido esta gravada em Laugh Tail.','De boa fe: honre a jornada ate Laugh Tail.','De ma fe: tome o tesouro a forca.',3200,66000,57,0,300,78),
(247,NULL,3,'Laugh Tail: A vontade dos D.','A vontade herdada de geracao em geracao chega ao seu destino.','De boa fe: honre a jornada ate Laugh Tail.','De ma fe: tome o tesouro a forca.',3200,66000,57,0,300,78),
(248,NULL,3,'Laugh Tail: Gol D. Roger','O confronto final contra Gol D. Roger, o Rei dos Piratas.','De boa fe: honre a jornada ate Laugh Tail.','De ma fe: tome o tesouro a forca.',3200,66000,57,0,300,78);
DELETE FROM tb_ilha_missoes WHERE ilha=47;
INSERT IGNORE INTO tb_ilha_missoes (ilha,cod_missao) VALUES (49,183),(49,184),(49,185),(49,186),(49,187),(49,188),(50,189),(50,190),(50,191),(50,192),(50,193),(50,194),(51,195),(51,196),(51,197),(51,198),(51,199),(51,200),(52,201),(52,202),(52,203),(52,204),(52,205),(52,206),(53,207),(53,208),(53,209),(53,210),(53,211),(53,212),(54,213),(54,214),(54,215),(54,216),(54,217),(54,218),(55,219),(55,220),(55,221),(55,222),(55,223),(55,224),(56,225),(56,226),(56,227),(56,228),(56,229),(56,230),(57,231),(57,232),(57,233),(57,234),(57,235),(57,236),(58,237),(58,238),(58,239),(58,240),(58,241),(58,242),(47,243),(47,244),(47,245),(47,246),(47,247),(47,248);

-- 19. Correcao campanha/incursao: Lingote de Aco (54) a venda em Sabaody
-- para a etapa 5 de Impel Down; recompensa de Water 7 ja recebida com
-- menos de 3 kits volta a ficar disponivel (quant corrigida no YAML).
INSERT IGNORE INTO tb_ilha_itens (ilha, cod_item, tipo_item) VALUES (42, 54, 15);
DELETE r FROM tb_incursao_recompensa_recebida r
  JOIN tb_usuarios u ON u.id = r.tripulacao_id AND u.campanha_enies_lobby = 9
  LEFT JOIN tb_usuario_itens i ON i.id = r.tripulacao_id AND i.cod_item = 202 AND i.tipo_item = 15
  WHERE r.ilha = 40 AND r.nivel = 1 AND COALESCE(i.quant, 0) < 3;

-- 20. Arte do mapa das ilhas novas: Ilha dos Homens-Peixe (49) reposicionada
-- junto a Red Line no lado do Novo Mundo (13,178), na altura de Sabaody,
-- onde foi desenhada a bolha da ilha nos tiles do Mapa_Mundi. Idempotente:
-- em banco novo o INSERT acima ja nasce na coordenada nova; em banco
-- existente este UPDATE move a ilha (a travessia le a coordenada de tb_mapa).
UPDATE tb_mapa SET x=13, y=178, mar=6 WHERE ilha=49;

-- 21. Alcunhas de chefe de ilha coerentes com cada arco (2026-12-13).
-- Ids novos 201-258 (ilha+200), 301 Impel Down; Raijin reusa 72
-- 'Senhor dos Raios' (Enel). Titulos antigos nao sao apagados nem
-- renomeados: quem ja ganhou algum mantem. 138 e a alcunha das
-- campanhas ao derrotar Shiliew, que apontava para titulo inexistente.
INSERT INTO `tb_titulos` (`cod_titulo`,`bonus_atr`,`bonus_atr_quant`,`nome`,`compartilhavel`,`nome_f`) VALUES
(201,0,0,'Protetor da Ilha Dawn',1,'Protetora da Ilha Dawn'),
(202,0,0,'Libertador de Shells Town',1,'Libertadora de Shells Town'),
(203,0,0,'Domador do Palhaço',1,'Domadora do Palhaço'),
(204,0,0,'Defensor da Vila Syrup',1,'Defensora da Vila Syrup'),
(205,0,0,'Guardião do Baratie',1,'Guardiã do Baratie'),
(206,0,0,'Libertador de Cocoyashi',1,'Libertadora de Cocoyashi'),
(207,0,0,'Sobrevivente de Loguetown',1,'Sobrevivente de Loguetown'),
(208,0,0,'Defensor de Lvneel',1,'Defensora de Lvneel'),
(209,0,0,'Terror de Burlywood',1,'Terror de Burlywood'),
(210,0,0,'Punho de GoldenRod',1,'Punho de GoldenRod'),
(211,0,0,'Libertador de Oubliette',1,'Libertadora de Oubliette'),
(212,0,0,'Guardião de Whitewood',1,'Guardiã de Whitewood'),
(213,0,0,'Campeão de North Coral',1,'Campeã de North Coral'),
(214,0,0,'Quebrador de Cartigen',1,'Quebradora de Cartigen'),
(215,0,0,'Herdeiro de Baterilla',1,'Herdeira de Baterilla'),
(216,0,0,'Terror de Zozu',1,'Terror de Zozu'),
(217,0,0,'Mestre da Ilha Karatê',1,'Mestre da Ilha Karatê'),
(218,0,0,'Estrategista de Avalien',1,'Estrategista de Avalien'),
(219,0,0,'Guardião de Torino',1,'Guardiã de Torino'),
(220,0,0,'Caçador do Cinturão das Luas',1,'Caçadora do Cinturão das Luas'),
(221,0,0,'Campeão de Kimotsu',1,'Campeã de Kimotsu'),
(222,0,0,'Defensor de Ilusia',1,'Defensora de Ilusia'),
(223,0,0,'Guardião da Memória de Ohara',1,'Guardiã da Memória de Ohara'),
(224,0,0,'Lâmina de Toroa',1,'Lâmina de Toroa'),
(225,0,0,'Domador de Las Camp',1,'Domadora de Las Camp'),
(226,0,0,'Terror de Kima',1,'Terror de Kima'),
(227,0,0,'Poderoso de Jumbo Town',1,'Poderosa de Jumbo Town'),
(228,0,0,'Sombra de Kagero',1,'Sombra de Kagero'),
(229,0,0,'Amigo de Laboon',1,'Amiga de Laboon'),
(230,0,0,'Caçador de Caçadores',1,'Caçadora de Caçadores'),
(231,0,0,'Testemunha do Duelo Eterno',1,'Testemunha do Duelo Eterno'),
(232,0,0,'Libertador de Drum',1,'Libertadora de Drum'),
(233,0,0,'Terror de Rainbase',1,'Terror de Rainbase'),
(234,0,0,'Defensor de Yuba',1,'Defensora de Yuba'),
(235,0,0,'Libertador de Alabasta',1,'Libertadora de Alabasta'),
(236,0,0,'Guardião de Nanohana',1,'Guardiã de Nanohana'),
(237,0,0,'Terror de Mock Town',1,'Terror de Mock Town'),
(238,0,0,'Buscador da Cidade de Ouro',1,'Buscadora da Cidade de Ouro'),
(239,0,0,'Vencedor do Davy Back Fight',1,'Vencedora do Davy Back Fight'),
(240,0,0,'Defensor de Water 7',1,'Defensora de Water 7'),
(241,0,0,'Pesadelo de Thriller Bark',1,'Pesadelo de Thriller Bark'),
(242,0,0,'Sobrevivente de Sabaody',1,'Sobrevivente de Sabaody'),
(243,0,0,'Desafiador de Mariejois',1,'Desafiadora de Mariejois'),
(244,0,0,'Libertador de Punk Hazard',1,'Libertadora de Punk Hazard'),
(245,0,0,'Domador da Neve',1,'Domadora da Neve'),
(247,0,0,'Herdeiro da Vontade dos D.',1,'Herdeira da Vontade dos D.'),
(248,0,0,'Aquele que Tocou o Sino Dourado',1,'Aquela que Tocou o Sino Dourado'),
(249,0,0,'Defensor da Ilha dos Homens-Peixe',1,'Defensora da Ilha dos Homens-Peixe'),
(250,0,0,'Libertador de Dressrosa',1,'Libertadora de Dressrosa'),
(251,0,0,'Amigo dos Minks',1,'Amiga dos Minks'),
(252,0,0,'Pesadelo da Big Mom',1,'Pesadelo da Big Mom'),
(253,0,0,'Libertador de Wano',1,'Libertadora de Wano'),
(254,0,0,'Guardião do Futuro',1,'Guardiã do Futuro'),
(255,0,0,'Amigo dos Gigantes',1,'Amiga dos Gigantes'),
(256,0,0,'Sonhador de Jaya',1,'Sonhadora de Jaya'),
(257,0,0,'Convidado das Kuja',1,'Convidada das Kuja'),
(258,0,0,'Sobrevivente de Marineford',1,'Sobrevivente de Marineford'),
(301,0,0,'Fugitivo de Impel Down',1,'Fugitiva de Impel Down'),
(138,0,0,'Algoz do Carcereiro-Chefe',1,'Algoz do Carcereiro-Chefe')
ON DUPLICATE KEY UPDATE `nome`=VALUES(`nome`), `nome_f`=VALUES(`nome_f`), `compartilhavel`=VALUES(`compartilhavel`);
