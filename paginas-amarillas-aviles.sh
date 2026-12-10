#!/bin/bash
# Páginas Amarillas del Ayuntamiento de Avilés — lanzador Linux (Java)
# Uso: ./paginas-amarillas-aviles.sh [--buscar movilidad | --listar | --probar ...]
set -e
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export PAGINAS_AVILES_CSV="${PAGINAS_AVILES_CSV:-$DIR/datos_contactos.csv}"

JAR="$DIR/dist/PaginasAmarillasAviles.jar"
if [ -f "$JAR" ]; then
  exec java -jar "$JAR" "$@"
fi

SRC="$DIR/java/PaginasAmarillasAviles.java"
CLASSDIR="$DIR/java"
if [ ! -f "$CLASSDIR/PaginasAmarillasAviles.class" ] || [ "$SRC" -nt "$CLASSDIR/PaginasAmarillasAviles.class" ]; then
  echo "Compilando versión Java…" >&2
  javac -encoding UTF-8 -d "$CLASSDIR" "$SRC"
fi
exec java -cp "$CLASSDIR" PaginasAmarillasAviles "$@"
