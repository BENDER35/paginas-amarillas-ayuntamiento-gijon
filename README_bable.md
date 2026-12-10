# Páxines Amarilles del Conceyu de Xixón

Ferramienta de busca en consola de **datos de contautu y persones de
referencia** del Conceyu de Gijón / Xixón (Plaza Mayor 1, 33201 Xixón ·
https://www.gijon.es), cola alcaldesa **Carmen Moriyón Entrialgo**
(2023-2027), el so equipu de gobiernu y les empreses municipales
(EMTUSA, EMULSA, EMA, Impulsa, Divertia…).

- **Windows:** versión **.NET** (`PaginasAmarillasAytoGijon.exe`, `buscar-gijon.cmd`)
- **Linux:** versión **Java** (`PaginasAmarillasGijon.jar`, `paginas-amarillas-gijon.sh`)

> Llingües: [Español](README.md) · [English](README_english.md) ·
> [Euskera](README_euskera.md) · [Bable / Asturianu](README_bable.md)
> — Guíes didáctiques completes en `Guia_bable.md` y nos demás `Guia_*.md`.

## Usu rápidu

```bash
# Linux (Java)
./paginas-amarillas-gijon.sh --listar
./paginas-amarillas-gijon.sh --buscar movilidad
./paginas-amarillas-gijon.sh --persona "Carmen Moriyon"   # ensin acentos tamién val
./paginas-amarillas-gijon.sh --categoria Deportes
./paginas-amarillas-gijon.sh --telefono 985
./paginas-amarillas-gijon.sh --detalle 1
./paginas-amarillas-gijon.sh --exportar json contautos.json
./paginas-amarillas-gijon.sh --probar
```

```bat
:: Windows (.NET)
buscar-gijon.cmd --listar
buscar-gijon.cmd --buscar movilidad
buscar-gijon.cmd --probar
```

Ensin opciones abre un **menú interactivu**. Opciones:
`--listar/-l`, `--buscar/-b <testu>`, `--categoria <testu>`,
`--persona <testu>`, `--telefono <testu>`, `--detalle <id>`,
`--exportar <txt|csv|json|vcf> <ruta>`, `--csv <ruta>`,
`--probar/--test`, `--version/-v`, `--ayuda/-h`. La busca ye
insensible a mayúscules y acentos. Códigu de salida `1` = ensin
resultaos, `2` = usu/error.

## Datos

`datos_contactos.csv` (36 rexistros: alcaldía, tenencies d'alcaldía,
conceyalíes 2023-2027, Policía Llocal 985 181 100/092, Bomberos
985 181 440/080, Proteición Civil, fundaciones, EMTUSA, EMULSA, EMA,
Impulsa, vivienda, Divertia, Cegisa…). Fontes públiques verificaes el
2026-12-10: la web oficial `gijon.es` (direutoriu y «Teléfonos
d'interés») y la composición del Plenu 2023-2027. **Verifica siempres en
https://www.gijon.es enantes d'un usu oficial.**

## Compilar

```bash
bash scripts/compilar.sh
bash tests/probar.sh
bash scripts/crear_release.sh 1.0.0
```

## Espeyu GitHub ⇄ GitLab

GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-gijon ·
GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-gijon

Espeyu bidireccional automáticu (aición de GitHub GitHub→GitLab, job de
CI de GitLab GitLab→GitHub, aición programada de GitHub cada 15
minutos), más los scripts llocales `scripts/mirror_push.sh` y
`scripts/mirror_sync.sh`. Ver `docs/MIRROR_VERIFICACION.md`.

## Llicencia

MIT — ver `LICENSE`.
