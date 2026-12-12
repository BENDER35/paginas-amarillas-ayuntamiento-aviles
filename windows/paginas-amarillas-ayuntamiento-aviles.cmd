@echo off
rem Lanzador Windows para Páginas Amarillas del Ayuntamiento de Avilés (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0paginas-amarillas-ayuntamiento-aviles.ps1" %*
exit /b %ERRORLEVEL%
