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

---

## Avisu llegal

- **Carácter non oficial:** Esti proyeutu ye una iniciativa ciudadana ya informativa, ensin vinculación cola alministración, organismu o empresa de la que se recueyen los datos. Nun ye un canal oficial d'atención nin de tramitación.
- **Veracidá y actualización:** Los datos vienen de fontes públiques y oficiales cuando asina s'indica, pero pueden contener fallos o quedar desactualizaos ensin preavisu. Verifica siempre la información na fonte oficial enantes de cualquier usu oficial o relevante.
- **Datos personales:** Solo s'inclúin datos de contautu públicos (cargos, teléfonos de centralina/servicios y webs institucionales). Si yes una persona afeutada y quies solicitar la correición, actualización o eliminación de los tos datos, abre un *issue* nesti repositoriu o contauta cola persona titular del proyeutu. El tratamientu realízase conforme al Reglamentu (UE) 2016/679 (RGPD) y la Llei Orgánica 3/2018 (LOPDGDD).
- **Propiedá intelectual y reutilización:** El códigu distribúise baxo la llicencia indicada en `LICENSE`, si esiste. Los datos y conteníos de terceros pertenecen a los sos correspondientes titulares y tienen que reutilizase respetando les condiciones publicaes por cada fonte (por exemplu, términos d'*open data* o llicencia ODbL cuando proceda).
- **Responsabilidá:** La persona autora nun responde del usu que se faiga de la información nin de los daños derivaos de decisiones tomaes basándose nella, nin de los conteníos de los sitios enllazaos. L'usu d'esti proyeutu implica aceptar esti avisu.
- **Emerxencies y unviu de currículums:** Nun uses los teléfonos, correos electrónicos nin direiciones d'esti direutoriu pa casos d'emerxencia nin pa unviar el tos currículum al departamentu de recursos humanos de nengún organismu nin empresa. Nuna emerxencia llama al 112 o contauta direutamente col serviciu oficial correspondiente, y pa unviar el tos currículum usa namái los canales oficiales d'emplegu de cada organismu o empresa. Esti proyeutu ye namái un direutoriu informativu y nun ye un canal oficial d'atención, tramitación nin selección de personal.

<!-- email-linkedin-v1.1.0 -->
## Busca por corréu electrónicu y LinkedIn (v1.1.0, 2026-12-13)

Toles les bases de datos d'esta serie acepten busca por corréu electrónicu y por cuenta de LinkedIn. Ferramienta común ensin dependencies:

```bash
python3 buscar_contactos.py --email testu
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

La columna `email_verificacion` amuesa l'estáu de cada corréu (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) y la columna `linkedin` contién la páxina corporativa verificada cuando esiste. Detalle por repositoriu: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
