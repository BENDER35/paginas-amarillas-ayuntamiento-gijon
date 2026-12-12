# Páginas Amarillas del Ayuntamiento de Gijón

Buscador en consola de **datos de contacto y personas de referencia** del
Ayuntamiento de Gijón / Xixón (Plaza Mayor 1, 33201 Gijón ·
https://www.gijon.es), con la alcaldesa **Carmen Moriyón Entrialgo**
(2023-2027), su equipo de gobierno y las empresas municipales
(EMTUSA, EMULSA, EMA, Impulsa, Divertia…).

- **Windows:** versión **.NET** (`PaginasAmarillasAytoGijon.exe`, `buscar-gijon.cmd`)
- **Linux:** versión **Java** (`PaginasAmarillasGijon.jar`, `paginas-amarillas-gijon.sh`)

> Idiomas: [Español](README.md) · [English](README_english.md) ·
> [Euskera](README_euskera.md) · [Bable / Asturiano](README_bable.md)
> — Guías didácticas completas en `Guia_espanol.md`, `Guia_english.md`,
> `Guia_euskera.md` y `Guia_bable.md`.

## Uso rápido

```bash
# Linux (Java)
./paginas-amarillas-gijon.sh --listar                  # todos los contactos
./paginas-amarillas-gijon.sh --buscar movilidad        # buscar en todos los campos
./paginas-amarillas-gijon.sh --persona "Carmen Moriyon" # sin acentos también vale
./paginas-amarillas-gijon.sh --categoria Deportes
./paginas-amarillas-gijon.sh --telefono 985
./paginas-amarillas-gijon.sh --detalle 1
./paginas-amarillas-gijon.sh --exportar json contactos.json
./paginas-amarillas-gijon.sh --probar                  # prueba automática
```

```bat
:: Windows (.NET)
buscar-gijon.cmd --listar
buscar-gijon.cmd --buscar movilidad
buscar-gijon.cmd --persona "Pelayo Barcia"
buscar-gijon.cmd --probar
```

Sin opciones entra en **modo interactivo** (menú 1-5, 0 salir).
Opciones: `--listar/-l`, `--buscar/-b <texto>`, `--categoria <texto>`,
`--persona <texto>`, `--telefono <texto>`, `--detalle <id>`,
`--exportar <txt|csv|json|vcf> <ruta>`, `--csv <ruta>`,
`--probar/--test`, `--version/-v`, `--ayuda/-h`.
Búsqueda insensible a mayúsculas y acentos. Código de salida `1` = sin
resultados, `2` = uso/error.

## Datos

`datos_contactos.csv` (36 registros: alcaldía, tenientes de alcaldía,
concejalías 2023-2027, Policía Local 985 181 100/092, Bomberos
985 181 440/080, Protección Civil, fundaciones, EMTUSA, EMULSA, EMA,
Impulsa, vivienda, Divertia, Cegisa…). Fuentes públicas verificadas el
2026-12-10: web oficial `gijon.es` (directorio y «Teléfonos de interés»)
y organigrama del Pleno 2023-2027. **Verifica siempre en
https://www.gijon.es antes de un uso oficial**; los cargos cambian con
los gobiernos municipales.

## Compilar

```bash
bash scripts/compilar.sh     # Java (.jar) + .NET win-x64 si hay SDK
bash tests/probar.sh         # prueba automática completa
bash scripts/crear_release.sh 1.0.0   # dist/PaginasAmarillasAytoGijon-v1.0.0.zip
```

## Espejo GitHub ⇄ GitLab

GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-gijon ·
GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-gijon

Espejo bidireccional automático: workflow de GitHub `GitHub → GitLab`
(`.github/workflows/mirror-a-gitlab.yml`), job de GitLab CI
`GitLab → GitHub` (`.gitlab-ci.yml`) y espejo programado cada 15 min
(`espejo-gitlab-a-github-programado.yml`). En local:
`scripts/mirror_push.sh` y `scripts/mirror_sync.sh`. Detalle y pruebas
en `docs/MIRROR_VERIFICACION.md`.

## Licencia

MIT — ver `LICENSE`.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`paginas-amarillas-gijon.sh`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/paginas-amarillas-ayuntamiento-gijon.cmd` / `windows/paginas-amarillas-ayuntamiento-gijon.ps1`, o el proyecto .NET: `dotnet/PaginasAmarillasAytoGijon/PaginasAmarillasAytoGijon.csproj` | `powershell -ExecutionPolicy Bypass -File windows\paginas-amarillas-ayuntamiento-gijon.ps1 --list` · `windows\paginas-amarillas-ayuntamiento-gijon.cmd` |
| Android (APK) | `android/paginas-amarillas-ayuntamiento-gijon.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/paginas-amarillas-ayuntamiento-gijon.sh` | `bash termux/paginas-amarillas-ayuntamiento-gijon.sh --install` · `bash termux/paginas-amarillas-ayuntamiento-gijon.sh --list` · `bash termux/paginas-amarillas-ayuntamiento-gijon.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-gijon · GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-gijon
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->
