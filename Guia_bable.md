# Guía didáctica — Páxines Amarilles del Conceyu de Xixón

Esta guía enseña, **paso a paso y ensin conocimientos previos**, a
instalar, usar y probar el programa en Windows y en Linux. Si solo
quieres usalu, vete al Pasu 3.

## Pasu 0. Qué vas obtener

Un buscador de consola con 36 rexistros: alcaldesa (Carmen Moriyón
Entrialgo, 2023-2027), vicealcaldes, conceyalíes (Movilidá, Cultura,
Deporte, Facienda, Urbanismu, Seguridá…), Policía Llocal, Bomberos,
Proteición Civil, fundaciones municipales y empreses municipales
(EMTUSA, EMULSA, EMA, Impulsa, Divertia, Cegisa…). Todo'l conteníu
vive nun únicu ficheru llexible: `datos_contactos.csv`.

## Pasu 1. Requisitos

| Sistema | Qué precises | Cómo saber si lo tienes |
|---|---|---|
| Linux | Java 17 o superior | `java -version` nuna terminal |
| Windows | .NET 10 **o** usar el `.exe` ya compiláu de la release | `dotnet --version` en CMD/PowerShell |

Si en Linux te falta Java: `sudo apt install default-jdk`.
Si Windows te pide'l runtime de .NET, instala «Microsoft .NET Desktop
Runtime» dende https://dotnet.microsoft.com/download .

## Pasu 2. Descomprimir y colocar los ficheros

1. Descomprime'l zip (`PaginasAmarillasAytoGijon-v1.0.0.zip`) nuna
   carpeta, por exemplu `~/Documentos/paginas-amarillas-ayuntamiento-gijon`.
2. **Nun separes** `datos_contactos.csv` de los execuables: el programa
   búscalu xunto a sí mesmu (tamién nes carpetes cimeres, o con
   `--csv RUTA`, o cola variable d'entornu `PAGINAS_GIJON_CSV`).
   Si nun lu atopa, usa unos datos mínimos incorporaos.

## Pasu 3. Usu diariu (lo importante)

### Linux (Java)

```bash
./paginas-amarillas-gijon.sh --listar                 # ver todo (36 rexistros)
./paginas-amarillas-gijon.sh --buscar movilidad       # testu en cualquier campu
./paginas-amarillas-gijon.sh --persona "Moriyon"      # por persona o cargu
./paginas-amarillas-gijon.sh --categoria Deportes     # por categoría
./paginas-amarillas-gijon.sh --telefono 985181100     # por teléfonu
./paginas-amarillas-gijon.sh --detalle 18             # ficha nᵘ 18 (Policía Llocal)
```

### Windows (.NET)

```bat
buscar-gijon.cmd --listar
buscar-gijon.cmd --buscar bomberos
buscar-gijon.cmd --persona "Pelayo Barcia"
```

O direutamente: `PaginasAmarillasAytoGijon.exe --buscar cultura`.

### Trucos que convén conocer

- **Ensin acentos tamién val**: `Moriyon`, `movilidad`, `DEPORTES`
  dan lo mesmo. La busca ignora mayúscules y acentos.
- **Ensin opciones = menú**: 1 llistar · 2 buscar testu · 3 categoría ·
  4 persona · 5 teléfonu · 0 salir.
- **Esportar**: `--exportar json salida.json` (tamién `csv`, `txt`,
  `vcf` pal móvil). Si va tres un filtru, esporta namái esi filtru:
  `--categoria Deportes --exportar vcf deportes.vcf`.
- **Errores**: ensin resultaos sale col códigu `1`; opción desconocía,
  col `2`. Útil en scripts.

## Pasu 4. Probar que funciona

```bash
bash tests/probar.sh        # Linux: compila y fai ~20 comprobaciones
./paginas-amarillas-gijon.sh --probar   # prueba interna rápida
```

En Windows: `buscar-gijon.cmd --probar` tien que finar en
`PRUEBA: 11/11 checks OK`. Si da fallu, revisa'l Pasu 1.

## Pasu 5. Compilar dende'l códigu (pa curiosos)

```bash
bash scripts/compilar.sh    # xenera dist/PaginasAmarillasGijon.jar y el .exe win-x64
bash scripts/crear_release.sh 1.0.0   # crea'l zip de release con sumes SHA256
```

- Java: `javac -encoding UTF-8 -d java java/PaginasAmarillasGijon.java`
  (un solu ficheru, ensin dependencies).
- .NET: `dotnet publish dotnet/PaginasAmarillasAytoGijon/... -r win-x64`.

## Pasu 6. Anovar los datos

Edita `datos_contactos.csv` con cualquier editor de testu respetando
los `;` y l'orden de columnes:
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;...`.
Depués vuelve executar `--probar`. **Verifica cada cambiu en
https://www.gijon.es** (direutoriu y «Teléfonos d'interés»): los cargos
municipales camuden tres cada eleición.

## Pasu 7. Espeyu GitHub ⇄ GitLab (si collaboras)

El repositoriu refléxase automáticamente ente GitHub y GitLab en dambes
direiciones. En llocal:

```bash
bash scripts/mirror_push.sh     # xube la rama actual a dambos llaos
bash scripts/mirror_sync.sh     # sincroniza en dambos sentíos
```

Detalle completu: `docs/MIRROR_VERIFICACION.md`.

## Resumen nuna llinia

Linux: `./paginas-amarillas-gijon.sh --buscar movilidad` ·
Windows: `buscar-gijon.cmd --buscar movilidad` ·
Prueba: `--probar` · Datos oficiales: https://www.gijon.es
