@echo off
rem Paginas Amarillas del Ayuntamiento de Gijon - lanzador Windows (.NET)
setlocal
set "DIR=%~dp0"
set "PAGINAS_GIJON_CSV=%DIR%datos_contactos.csv"
if exist "%DIR%dist\PaginasAmarillasAytoGijon.exe" (
  "%DIR%dist\PaginasAmarillasAytoGijon.exe" %*
  exit /b %ERRORLEVEL%
)
if exist "%DIR%dotnet\PaginasAmarillasAytoGijon\PaginasAmarillasAytoGijon.csproj" (
  dotnet run --project "%DIR%dotnet\PaginasAmarillasAytoGijon\PaginasAmarillasAytoGijon.csproj" -- %*
  exit /b %ERRORLEVEL%
)
echo No se encontro el ejecutable ni el proyecto .NET. Revisa la Guia_espanol.md
exit /b 2
