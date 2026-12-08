#!/bin/bash
# Script: cria lotes de 25 arquivos vazios em sequência
# Autor: Matheus - Escola da Nuvem

NOME="matheus"   # prefixo dos arquivos
QTD=25           # quantidade por lote
ultimo=0         # maior número encontrado

# 1) Procura o maior número já existente
for arquivo in ${NOME}*; do
    [ -e "$arquivo" ] || continue       # ignora se não existir nenhum
    num=${arquivo#$NOME}                # tira o "matheus" e sobra o número
    if [[ "$num" =~ ^[0-9]+$ ]] && (( num > ultimo )); then
        ultimo=$num
    fi
done

# 2) Calcula o próximo lote
inicio=$((ultimo + 1))
fim=$((ultimo + QTD))

# 3) Cria os arquivos vazios
for i in $(seq $inicio $fim); do
    touch "${NOME}${i}"
done

echo "Criados: ${NOME}${inicio} até ${NOME}${fim}"
