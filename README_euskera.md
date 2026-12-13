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

---

## Lege-oharra

- **Izaki ez-ofiziala:** Proiektu hau herritarren ekimen informatiboa da, eta ez du loturarik datuak biltzen diren administrazio, erakunde edo enpresarekin. Ez da arreta edo tramiteetarako bide ofizial bat.
- **Egiazintasuna eta eguneratzea:** Datuak iturri publiko eta ofizialetatik datoz, hala adierazita dagoenean, baina akatsak izan ditzakete edo eguneratu gabe gelditu daitezke aurretiko abisurik gabe. Egiaztatu informazioa beti iturri ofizialean, erabilera ofizial edo garrantzitsuren aurretik.
- **Datu pertsonalak:** Harremanetarako datu publikoak bakarrik sartzen dira (kargu publikoak, zentralitako eta zerbitzuetako telefonoak, eta erakunde-webguneak). Kaltetutako pertsona bazara eta zure datuen zuzenketa, eguneratzea edo ezabatzea eskatu nahi baduzu, ireki *issue* bat biltegi honetan edo jarri harremanetan proiektuaren titularrarekin. Tratamendua (EB) 2016/679 Erregelamenduaren (DBEO/GDPR) eta 3/2018 Lege Organikoaren (LOPDGDD) arabera egiten da.
- **Jabetza intelektuala eta berrerabilpena:** Kodea `LICENSE` fitxategian adierazitako lizentziaren babesean banatzen da, halakorik badago. Hirugarrenen datuak eta edukiak dagozkien titularrenak dira, eta iturri bakoitzak argitaratutako baldintzak errespetatuz berrerabili behar dira (adibidez, open data baldintzak edo ODbL lizentzia, hala dagokionean).
- **Erantzukizuna:** Egilea ez da informazioaren erabileraz, horretan oinarritutako erabakietatik sortutako kalteez, ezta estekatutako guneetako edukiez ere erantzule egiten. Proiektu hau erabiltzeak lege-oharra onartzea dakar.
- **Larrialdiak eta curriculumak bidaltzea:** Ez erabili direktorio honetako telefonoak, helbide elektronikoak ezta helbideak ere larrialdietarako edo erakunderen edo enpresaren giza baliabideen sailera zure curriculuma bidaltzeko. Larrialdi-kasu batean deitu 112 zenbakira edo jarri harremanetan zuzenean dagokion zerbitzu ofizialarekin, eta zure curriculuma bidaltzeko erabili erakunde edo enpresa bakoitzaren lan-kanal ofizialak bakarrik. Proiektu hau informazio-direktorio bat baino ez da, eta ez da arreta, izapide edo langileen hautaketarako bide ofizial bat.

<!-- email-linkedin-v1.1.0 -->
## Posta elektronikoaren eta LinkedInen bidezko bilaketa (v1.1.0, 2026-12-13)

Serie honetako datu-base guztiek posta elektronikoaren eta LinkedIn kontuaren bidezko bilaketa onartzen dute. Mendekotasunik gabeko tresna komun:

```bash
python3 buscar_contactos.py --email testua
python3 buscar_contactos.py --linkedin enpresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

`email_verificacion` zutabeak posta bakoitzaren egoera erakusten du (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) eta `linkedin` zutabeak egiaztatutako enpresa orria dauka existitzen bada. Xehetasunak: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
