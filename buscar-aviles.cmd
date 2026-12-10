@echo off
rem Paginas Amarillas del Ayuntamiento de Aviles - lanzador Windows (.NET)
setlocal
set "DIR=%~dp0"
set "PAGINAS_AVILES_CSV=%DIR%datos_contactos.csv"
if exist "%DIR%PaginasAmarillasAytoAviles.exe" (
  "%DIR%PaginasAmarillasAytoAviles.exe" %*
  exit /b %ERRORLEVEL%
)
if exist "%DIR%dist\PaginasAmarillasAytoAviles.exe" (
  "%DIR%dist\PaginasAmarillasAytoAviles.exe" %*
  exit /b %ERRORLEVEL%
)
if exist "%DIR%dotnet\PaginasAmarillasAytoAviles\PaginasAmarillasAytoAviles.csproj" (
  dotnet run --project "%DIR%dotnet\PaginasAmarillasAytoAviles\PaginasAmarillasAytoAviles.csproj" -- %*
  exit /b %ERRORLEVEL%
)
echo No se encontro el ejecutable ni el proyecto .NET. Revisa la Guia_espanol.md
exit /b 2
