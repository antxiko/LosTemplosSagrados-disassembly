#!/bin/sh
# Lo que el reensamblado NO puede cazar: que unos datos se lean como codigo, que un comentario caiga fuera de sitio o que un byte no este explicado.
# Uso: sanidad.sh listado
set -e
m=$1
PY=${PY:-python3}
W=${W:-work}
export JUEGO="$m"
ORG=$($PY tools/modulos.py org "$m")
TAM=$($PY tools/modulos.py tam "$m")
export ORG TAM
$PY tools/check_trace.py "$W/$m.trace.json" "src/$m.nocode"
$PY tools/check_datos_como_codigo.py "$W" src
$PY tools/check_entradas.py "src/$m.entries" "src/$m.notes" "src/$m.nocode"
$PY tools/check_notas.py "src/$m.notes" "src/$m.asm"
$PY tools/valida_c.py "src/$m.asm" "src/$m.notes"
$PY tools/presupuesto.py "$W" src
