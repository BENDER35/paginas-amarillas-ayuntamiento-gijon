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

---

## Legal notice

- **Unofficial nature:** This is a citizen, information-only initiative, with no affiliation to the administration, body or company whose data are collected here. It is not an official service or processing channel.
- **Accuracy and updates:** The data come from public, official sources where stated, but may contain errors or become outdated without prior notice. Always verify the information at the official source before any official or relevant use.
- **Personal data:** Only public contact data are included (public offices, switchboard/service phone numbers and institutional websites). If you are an affected person and wish to request correction, updating or deletion of your data, please open an issue in this repository or contact the project owner. Processing complies with Regulation (EU) 2016/679 (GDPR) and Spanish Organic Law 3/2018 (LOPDGDD).
- **Intellectual property and reuse:** The code is distributed under the licence stated in `LICENSE`, if any. Third-party data and content belong to their respective owners and must be reused in accordance with the terms published by each source (for example, open data terms or the ODbL licence where applicable).
- **Liability:** The author is not liable for how the information is used, for damage arising from decisions based on it, or for the content of linked sites. Using this project implies acceptance of this notice.
- **Emergencies and submitting CVs:** Do not use the phone numbers, email addresses or postal addresses in this directory for emergencies or to send your CV to the human resources department of any body or company listed here. In an emergency call 112 or contact the relevant official service directly, and to submit your CV use only the official employment channels of each body or company. This project is only an information directory and is not an official channel for assistance, processing or staff recruitment.

<!-- email-linkedin-v1.1.0 -->
## Search by email and LinkedIn (v1.1.0, 2026-12-13)

Every database in this series supports searching by email address and by LinkedIn account. Common dependency-free tool:

```bash
python3 buscar_contactos.py --email text
python3 buscar_contactos.py --linkedin company
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

The `email_verificacion` column shows each email's status (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) and the `linkedin` column holds the verified corporate page when one exists. Per-repository detail: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
