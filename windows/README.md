# Windows — Páginas Amarillas del Ayuntamiento de Gijón

Versión Windows de este repo.

- Proyecto .NET (Windows): `dotnet/PaginasAmarillasAytoGijon/PaginasAmarillasAytoGijon.csproj`
- Lanzador/es en raíz: `buscar-gijon.cmd`, `buscar-gijon.ps1`

Uso:

```powershell
 powershell -ExecutionPolicy Bypass -File windows\paginas-amarillas-ayuntamiento-gijon.ps1 --list
 windows\paginas-amarillas-ayuntamiento-gijon.cmd
```

El lanzador detecta .exe publicado, proyecto .NET, lanzador PowerShell/CMD de la raíz, Python, Java o shell vía WSL (ver PLATAFORMAS.md).
