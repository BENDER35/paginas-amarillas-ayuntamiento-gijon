#!/bin/bash
# Páginas Amarillas del Ayuntamiento de Gijón — lanzador Linux (Java)
# Uso: ./paginas-amarillas-gijon.sh [--buscar movilidad | --listar | --probar ...]
set -e
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export PAGINAS_GIJON_CSV="${PAGINAS_GIJON_CSV:-$DIR/datos_contactos.csv}"

JAR="$DIR/dist/PaginasAmarillasGijon.jar"
if [ -f "$JAR" ]; then
  exec java -jar "$JAR" "$@"
fi

SRC="$DIR/java/PaginasAmarillasGijon.java"
CLASSDIR="$DIR/java"
if [ ! -f "$CLASSDIR/PaginasAmarillasGijon.class" ] || [ "$SRC" -nt "$CLASSDIR/PaginasAmarillasGijon.class" ]; then
  echo "Compilando versión Java…" >&2
  javac -encoding UTF-8 -d "$CLASSDIR" "$SRC"
fi
exec java -cp "$CLASSDIR" PaginasAmarillasGijon "$@"
