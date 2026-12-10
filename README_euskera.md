# Gijongo Udalaren Orri Horiak

Gijón / Xixongo Udalaren **harremanetarako datuak eta erreferentziazko
pertsonak** kontsultan bilatzeko tresna: **Carmen Moriyón Entrialgo**
alkatesea (2023-2027), bere gobernu-taldea eta udal enpresak (EMTUSA,
EMULSA, EMA, Impulsa, Divertia…). Plaza Mayor 1, 33201 Gijón ·
https://www.gijon.es

- **Windows:** **.NET** bertsioa (`PaginasAmarillasAytoGijon.exe`, `buscar-gijon.cmd`)
- **Linux:** **Java** bertsioa (`PaginasAmarillasGijon.jar`, `paginas-amarillas-gijon.sh`)

> Hizkuntzak: [Gaztelania](README.md) · [Ingelesa](README_english.md) ·
> [Euskara](README_euskera.md) · [Bable / Asturiera](README_bable.md)
> — Gida didaktiko osoak `Guia_euskera.md` eta beste `Guia_*.md` fitxategietan.

## Erabilera azkarra

```bash
# Linux (Java)
./paginas-amarillas-gijon.sh --listar
./paginas-amarillas-gijon.sh --buscar movilidad
./paginas-amarillas-gijon.sh --persona "Carmen Moriyon"   # azenturik gabe ere bai
./paginas-amarillas-gijon.sh --categoria Deportes
./paginas-amarillas-gijon.sh --telefono 985
./paginas-amarillas-gijon.sh --detalle 1
./paginas-amarillas-gijon.sh --exportar json kontaktuak.json
./paginas-amarillas-gijon.sh --probar
```

```bat
:: Windows (.NET)
buscar-gijon.cmd --listar
buscar-gijon.cmd --buscar movilidad
buscar-gijon.cmd --probar
```

Aukerarik gabe **menu interaktiboa** irekitzen da. Aukerak:
`--listar/-l`, `--buscar/-b <testua>`, `--categoria <testua>`,
`--persona <testua>`, `--telefono <testua>`, `--detalle <id>`,
`--exportar <txt|csv|json|vcf> <bidea>`, `--csv <bidea>`,
`--probar/--test`, `--version/-v`, `--ayuda/-h`. Bilaketa maiuskula eta
azentuarekiko axolagabea da. Irteera-kodea `1` = emaitzarik ez,
`2` = erabilera/errorea.

## Datuak

`datos_contactos.csv` (36 erregistro: alkateordetzak, 2023-2027ko
randoak, Udaltzaingoa 985 181 100/092, Suhiltzaileak 985 181 440/080,
Babes Zibila, fundazioak, EMTUSA, EMULSA, EMA, Impulsa, etxebizitza,
Divertia, Cegisa…). 2026-12-10ean egiaztatutako iturri publikoak:
`gijon.es` webgune ofiziala (direktorioa eta «Intereseko telefonoak»)
eta 2023-2027ko Udalbatzaren osaketa. **Egiaztatu beti helbidean:
https://www.gijon.es erabilera ofiziala egin aurretik.**

## Konpilatzea

```bash
bash scripts/compilar.sh
bash tests/probar.sh
bash scripts/crear_release.sh 1.0.0
```

## GitHub ⇄ GitLab ispilua

GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-gijon ·
GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-gijon

Bi norabideko ispilatze automatikoa (GitHub Action GitHub→GitLab,
GitLab CI job GitLab→GitHub, GitHub Action programatua 15 minutuero),
eta tokian tokiko `scripts/mirror_push.sh` eta
`scripts/mirror_sync.sh`. Ikus `docs/MIRROR_VERIFICACION.md`.

## Lizentzia

MIT — ikus `LICENSE`.
