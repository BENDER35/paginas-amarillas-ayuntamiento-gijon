# Páginas Amarillas del Ayuntamiento de Gijón — lanzador Windows (.NET / PowerShell)
# Uso: .\buscar-gijon.ps1 --buscar movilidad
$Dir = Split-Path -Parent $MyInvocation.MyCommand.Path
$env:PAGINAS_GIJON_CSV = Join-Path $Dir "datos_contactos.csv"
$Exe = Join-Path $Dir "dist\PaginasAmarillasAytoGijon.exe"
$Proj = Join-Path $Dir "dotnet\PaginasAmarillasAytoGijon\PaginasAmarillasAytoGijon.csproj"
if (Test-Path $Exe) { & $Exe @args; exit $LASTEXITCODE }
if (Test-Path $Proj) { dotnet run --project $Proj -- @args; exit $LASTEXITCODE }
Write-Error "No se encontro el ejecutable ni el proyecto .NET. Revisa Guia_espanol.md"
exit 2
