# Windows — Páginas Amarillas del Ayuntamiento de Avilés

Versión Windows de este repo.

- Proyecto .NET (Windows): `dotnet/PaginasAmarillasAytoAviles/PaginasAmarillasAytoAviles.csproj`
- Lanzador/es en raíz: `buscar-aviles.cmd`, `buscar-aviles.ps1`

Uso:

```powershell
 powershell -ExecutionPolicy Bypass -File windows\paginas-amarillas-ayuntamiento-aviles.ps1 --list
 windows\paginas-amarillas-ayuntamiento-aviles.cmd
```

El lanzador detecta .exe publicado, proyecto .NET, lanzador PowerShell/CMD de la raíz, Python, Java o shell vía WSL (ver PLATAFORMAS.md).
