#!/bin/bash
# Crea PaginasAmarillasAytoGijon-v<VERSION>.zip listo para adjuntar a una release.
# Uso: bash scripts/crear_release.sh [version]   (por defecto: 1.0.0)
set -e
VERSION="${1:-1.0.0}"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$DIR"
STAGE="dist/stage-v$VERSION"
ZIP="dist/PaginasAmarillasAytoGijon-v$VERSION.zip"
rm -rf "$STAGE"

bash scripts/compilar.sh
mkdir -p "$STAGE/bin" "$STAGE/java" "$STAGE/dotnet/PaginasAmarillasAytoGijon" "$STAGE/scripts" "$STAGE/tests" "$STAGE/docs" "$STAGE/.github/workflows"

# Documentación y datos (raíz)
cp README*.md Guia_*.md LICENSE datos_contactos.csv "$STAGE/"
cp paginas-amarillas-gijon.sh buscar-gijon.cmd buscar-gijon.ps1 "$STAGE/"
# Código fuente
cp java/PaginasAmarillasGijon.java "$STAGE/java/"
cp dotnet/PaginasAmarillasAytoGijon/Program.cs dotnet/PaginasAmarillasAytoGijon/PaginasAmarillasAytoGijon.csproj "$STAGE/dotnet/PaginasAmarillasAytoGijon/"
cp scripts/*.sh "$STAGE/scripts/"
cp tests/probar.sh "$STAGE/tests/"
cp docs/*.md "$STAGE/docs/" 2>/dev/null || true
cp .github/workflows/*.yml "$STAGE/.github/workflows/"
cp .gitlab-ci.yml "$STAGE/"
# Binarios
cp dist/PaginasAmarillasGijon.jar "$STAGE/bin/"
cp dist/PaginasAmarillasGijon.jar "$STAGE/PaginasAmarillasGijon.jar"
if [ -f dist/win-x64/PaginasAmarillasAytoGijon.exe ]; then
  cp dist/win-x64/PaginasAmarillasAytoGijon.exe "$STAGE/bin/"
  cp dist/win-x64/PaginasAmarillasAytoGijon.exe "$STAGE/PaginasAmarillasAytoGijon.exe"
fi
cp datos_contactos.csv "$STAGE/bin/" 2>/dev/null || true

cat > "$STAGE/LEEME_RELEASE.txt" <<EOF
Páginas Amarillas del Ayuntamiento de Gijón v$VERSION
=====================================================
Linux (Java):  ./paginas-amarillas-gijon.sh        (o: java -jar PaginasAmarillasGijon.jar --listar)
Windows (.NET): buscar-gijon.cmd                   (o: PaginasAmarillasAytoGijon.exe --listar)
Datos:           datos_contactos.csv  (debe quedar junto a los ejecutables)
Guía:            Guia_espanol.md (también EN / Euskera / Bable)
Prueba rápida:   --probar   Ejemplo: --buscar movilidad
Verifica siempre los datos en https://www.gijon.es antes de un uso oficial.
EOF

# Sumas de comprobación de los binarios
( cd "$STAGE" && sha256sum bin/PaginasAmarillasGijon.jar bin/PaginasAmarillasAytoGijon.exe datos_contactos.csv > CHECKSUMS_SHA256.txt 2>/dev/null || sha256sum bin/PaginasAmarillasGijon.jar datos_contactos.csv > CHECKSUMS_SHA256.txt )

rm -f "$ZIP"
(cd dist && zip -r -q "PaginasAmarillasAytoGijon-v$VERSION.zip" "stage-v$VERSION")
sha256sum "$ZIP" > "$ZIP.sha256"
echo "Creado: $ZIP"
ls -lh "$ZIP"
