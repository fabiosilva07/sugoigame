#!/bin/bash
# Inicializacao automatica do banco na PRIMEIRA subida (volume vazio).
# Ordem: schema do fork -> dados oficiais (seed parcial) -> seed-local.
set -euo pipefail
DB="${MARIADB_DATABASE:-sugoi_v2}"
echo "[sugoigame] importando schema..."
mariadb -uroot -p"${MARIADB_ROOT_PASSWORD}" "$DB" < /seed/01-schema.sql
echo "[sugoigame] importando dados oficiais..."
for f in /seed/oficial/tb_*.sql; do
  echo "[sugoigame]  $f"
  # Alguns arquivos usam o prefixo sugoi. e outros sugoi_v2.: normaliza.
  # Os arquivos oficiais estao em ISO-8859-1 (ex.: "Topazio" com acento em
  # tb_item_reagents); sem --default-character-set=utf8mb4 o cliente assume
  # utf8mb4 e a importacao morre com ERROR 1366 no meio, deixando o banco
  # parcial (sem tb_mapa, tb_variavel_global e sem o seed-local).
  sed -e "s/INTO sugoi\./INTO $DB./g" -e "s/INTO sugoi_v2\./INTO $DB./g" "$f" \
    | mariadb --default-character-set=utf8mb4 -uroot -p"${MARIADB_ROOT_PASSWORD}" "$DB"
done
echo "[sugoigame] importando seed-local.sql..."
mariadb --default-character-set=utf8mb4 -uroot -p"${MARIADB_ROOT_PASSWORD}" "$DB" < /seed/03-seed-local.sql
echo "[sugoigame] banco pronto:"
mariadb -uroot -p"${MARIADB_ROOT_PASSWORD}" -N -e \
  "SELECT CONCAT(COUNT(*),' tabelas') FROM information_schema.tables WHERE table_schema='$DB';"
