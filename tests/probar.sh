#!/bin/bash
# Prueba automática: Java (Linux) y .NET (donde haya SDK). Sale con código !=0 si algo falla.
set -u
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$DIR"
export PAGINAS_AVILES_CSV="$DIR/datos_contactos.csv"
FALLOS=0
LOG=/tmp/paginas-aviles-prueba.log

ok()   { echo "PASS $1"; }
fail() { echo "FAIL $1"; sed 's/^/    /' "$LOG" 2>/dev/null | head -n 20; FALLOS=$((FALLOS+1)); }

ejecuta() { local n="$1"; shift; if "$@" >"$LOG" 2>&1; then ok "$n"; else fail "$n"; fi; }
ejecuta_grep() { local n="$1" p="$2"; shift 2; if "$@" >"$LOG" 2>&1 && grep -qi "$p" "$LOG"; then ok "$n"; else fail "$n"; fi; }

echo "== Compilar Java =="
javac -encoding UTF-8 -d java java/PaginasAmarillasAviles.java >"$LOG" 2>&1 || fail "compilar Java"

ejecuta       "java --version" java -cp java PaginasAmarillasAviles --version
ejecuta       "java --probar (interna)" java -cp java PaginasAmarillasAviles --probar
ejecuta       "java --listar" java -cp java PaginasAmarillasAviles --listar
ejecuta_grep  "java --buscar movilidad" "Movilidad" java -cp java PaginasAmarillasAviles --buscar movilidad
ejecuta       "java --buscar DEPORTES (mayúsculas)" java -cp java PaginasAmarillasAviles --buscar DEPORTES
ejecuta_grep  "java --persona 'Marivi Monteserin' (sin acento)" "Monteserín" java -cp java PaginasAmarillasAviles --persona "Marivi Monteserin"
ejecuta       "java --persona 'Pelayo Garcia'" java -cp java PaginasAmarillasAviles --persona "Pelayo Garcia"
ejecuta       "java --categoria Cultura" java -cp java PaginasAmarillasAviles --categoria Cultura
ejecuta       "java --telefono 985" java -cp java PaginasAmarillasAviles --telefono 985
ejecuta_grep  "java --detalle 1" "Plaza de España" java -cp java PaginasAmarillasAviles --detalle 1
ejecuta       "java exportar json" java -cp java PaginasAmarillasAviles --buscar Aviles --exportar json /tmp/paginas-aviles.json
if [ -s /tmp/paginas-aviles.json ] && grep -q nombre /tmp/paginas-aviles.json; then ok "json contiene datos"; else echo "FAIL json contiene datos"; FALLOS=$((FALLOS+1)); fi
ejecuta       "java exportar vcf" java -cp java PaginasAmarillasAviles --exportar vcf /tmp/paginas-aviles.vcf
if grep -q VCARD /tmp/paginas-aviles.vcf 2>/dev/null; then ok "vcf contiene VCARD"; else echo "FAIL vcf contiene VCARD"; FALLOS=$((FALLOS+1)); fi

java -cp java PaginasAmarillasAviles --buscar zzzznoexiste >"$LOG" 2>&1; [ $? -eq 1 ] && ok "java sin resultados -> sale 1" || fail "java sin resultados -> sale 1"
java -cp java PaginasAmarillasAviles --inventado >"$LOG" 2>&1;        [ $? -eq 2 ] && ok "java opción desconocida -> sale 2" || fail "java opción desconocida -> sale 2"
printf '1\n0\n' | java -cp java PaginasAmarillasAviles >"$LOG" 2>&1;  [ $? -eq 0 ] && ok "java interactivo (tubería 1+0)" || fail "java interactivo (tubería 1+0)"
ejecuta       "lanzador paginas-amarillas-aviles.sh" ./paginas-amarillas-aviles.sh --buscar Turismo

if command -v dotnet >/dev/null 2>&1; then
  echo "== .NET =="
  ejecuta "dotnet build" dotnet build dotnet/PaginasAmarillasAytoAviles/PaginasAmarillasAytoAviles.csproj --nologo -v q
  ejecuta       "dotnet --probar (interna)" dotnet run --project dotnet/PaginasAmarillasAytoAviles/PaginasAmarillasAytoAviles.csproj --no-build -- --probar
  ejecuta_grep  "dotnet --buscar movilidad" "Movilidad" dotnet run --project dotnet/PaginasAmarillasAytoAviles/PaginasAmarillasAytoAviles.csproj --no-build -- --buscar movilidad
  ejecuta       "dotnet --persona 'Raquel Ruiz'" dotnet run --project dotnet/PaginasAmarillasAytoAviles/PaginasAmarillasAytoAviles.csproj --no-build -- --persona "Raquel Ruiz"
  ejecuta       "dotnet --listar" dotnet run --project dotnet/PaginasAmarillasAytoAviles/PaginasAmarillasAytoAviles.csproj --no-build -- --listar
  ejecuta       "dotnet exportar json" dotnet run --project dotnet/PaginasAmarillasAytoAviles/PaginasAmarillasAytoAviles.csproj --no-build -- --exportar json /tmp/paginas-aviles-dotnet.json
else
  echo "AVISO: dotnet no está instalado; se omite .NET."
fi

echo
if [ "$FALLOS" -eq 0 ]; then echo "RESULTADO: TODO CORRECTO ✔"; else echo "RESULTADO: $FALLOS FALLO(S) ✘"; exit 1; fi
