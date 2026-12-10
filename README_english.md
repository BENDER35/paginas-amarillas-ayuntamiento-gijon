# Gijón City Council Yellow Pages

Console search tool for **contact details and reference people** of the
Gijón / Xixón City Council (Plaza Mayor 1, 33201 Gijón ·
https://www.gijon.es), with Mayor **Carmen Moriyón Entrialgo**
(2023-2027), her government team and municipal companies
(EMTUSA, EMULSA, EMA, Impulsa, Divertia…).

- **Windows:** **.NET** version (`PaginasAmarillasAytoGijon.exe`, `buscar-gijon.cmd`)
- **Linux:** **Java** version (`PaginasAmarillasGijon.jar`, `paginas-amarillas-gijon.sh`)

> Languages: [Español](README.md) · [English](README_english.md) ·
> [Euskera](README_euskera.md) · [Bable / Asturian](README_bable.md)
> — Full didactic guides in `Guia_english.md` and the other `Guia_*.md` files.

## Quick start

```bash
# Linux (Java)
./paginas-amarillas-gijon.sh --listar
./paginas-amarillas-gijon.sh --buscar movilidad
./paginas-amarillas-gijon.sh --persona "Carmen Moriyon"   # accents optional
./paginas-amarillas-gijon.sh --categoria Deportes
./paginas-amarillas-gijon.sh --telefono 985
./paginas-amarillas-gijon.sh --detalle 1
./paginas-amarillas-gijon.sh --exportar json contacts.json
./paginas-amarillas-gijon.sh --probar
```

```bat
:: Windows (.NET)
buscar-gijon.cmd --listar
buscar-gijon.cmd --buscar movilidad
buscar-gijon.cmd --probar
```

With no options it opens an **interactive menu**. Options:
`--listar/-l`, `--buscar/-b <text>`, `--categoria <text>`,
`--persona <text>`, `--telefono <text>`, `--detalle <id>`,
`--exportar <txt|csv|json|vcf> <path>`, `--csv <path>`,
`--probar/--test`, `--version/-v`, `--ayuda/-h`. Search is
case- and accent-insensitive. Exit code `1` = no results, `2` = usage/error.

## Data

`datos_contactos.csv` (36 records: mayor's office, deputy mayors,
2023-2027 departments, Local Police 985 181 100/092, Firefighters
985 181 440/080, Civil Protection, foundations, EMTUSA, EMULSA, EMA,
Impulsa, housing, Divertia, Cegisa…). Public sources verified on
2026-12-10: the official `gijon.es` website (directory and
“Telephone numbers of interest”) and the 2023-2027 Council composition.
**Always verify at https://www.gijon.es before official use.**

## Build

```bash
bash scripts/compilar.sh
bash tests/probar.sh
bash scripts/crear_release.sh 1.0.0
```

## GitHub ⇄ GitLab mirror

GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-gijon ·
GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-gijon

Automatic bidirectional mirror (GitHub Action GitHub→GitLab, GitLab CI
job GitLab→GitHub, scheduled GitHub Action every 15 min), plus local
`scripts/mirror_push.sh` and `scripts/mirror_sync.sh`.
See `docs/MIRROR_VERIFICACION.md`.

## Licence

MIT — see `LICENSE`.
