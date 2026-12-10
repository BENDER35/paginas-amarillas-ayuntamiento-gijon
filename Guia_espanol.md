# Guía didáctica — Páginas Amarillas del Ayuntamiento de Gijón

Esta guía enseña, **paso a paso y sin conocimientos previos**, a
instalar, usar y probar el programa en Windows y en Linux. Si solo
quieres usarlo, ve al Paso 3.

## Paso 0. Qué vas a obtener

Un buscador de consola con 36 registros: alcaldesa (Carmen Moriyón
Entrialgo, 2023-2027), vicealcaldes, concejalías (Movilidad, Cultura,
Deportes, Hacienda, Urbanismo, Seguridad…), Policía Local, Bomberos,
Protección Civil, fundaciones municipales y empresas municipales
(EMTUSA, EMULSA, EMA, Impulsa, Divertia, Cegisa…). Todo el contenido
vive en un único fichero legible: `datos_contactos.csv`.

## Paso 1. Requisitos

| Sistema | Qué necesitas | Cómo saber si lo tienes |
|---|---|---|
| Linux | Java 17 o superior | `java -version` en una terminal |
| Windows | .NET 10 **o** usar el `.exe` ya compilado de la release | `dotnet --version` en CMD/PowerShell |

Si en Linux te falta Java: `sudo apt install default-jdk`.
El `.exe` de Windows publicado es *single-file* pero necesita el
runtime de .NET si se compiló sin autodespliegue; si el sistema no lo
tiene, te lo dirá y puedes instalar «Microsoft .NET Desktop Runtime»
desde https://dotnet.microsoft.com/download .

## Paso 2. Descomprimir y colocar los ficheros

1. Descomprime el zip (`PaginasAmarillasAytoGijon-v1.0.0.zip`) en una
   carpeta, por ejemplo `~/Documentos/paginas-amarillas-ayuntamiento-gijon`.
2. **No separes** `datos_contactos.csv` de los ejecutables: el programa
   lo busca junto a sí mismo (también en las carpetas superiores, o con
   `--csv RUTA`, o con la variable de entorno `PAGINAS_GIJON_CSV`).
   Si no lo encuentra, usa unos datos mínimos incorporados y avisa.

## Paso 3. Uso diario (lo importante)

### Linux (Java)

```bash
./paginas-amarillas-gijon.sh --listar                 # ver todo (36 registros)
./paginas-amarillas-gijon.sh --buscar movilidad       # texto en cualquier campo
./paginas-amarillas-gijon.sh --persona "Moriyón"      # por persona o cargo
./paginas-amarillas-gijon.sh --categoria Deportes     # por categoría
./paginas-amarillas-gijon.sh --telefono 985181100     # por teléfono
./paginas-amarillas-gijon.sh --detalle 18             # ficha nº 18 (Policía Local)
```

### Windows (.NET)

```bat
buscar-gijon.cmd --listar
buscar-gijon.cmd --buscar bomberos
buscar-gijon.cmd --persona "Pelayo Barcia"
```

O directamente: `PaginasAmarillasAytoGijon.exe --buscar cultura`.

### Trucos que conviene saber

- **Sin acentos también funciona**: `Moriyon`, `movilidad`, `DEPORTES`
  dan lo mismo. La búsqueda ignora mayúsculas y acentos.
- **Sin opciones = menú**: 1 listar · 2 buscar texto · 3 categoría ·
  4 persona · 5 teléfono · 0 salir.
- **Exportar**: `--exportar json salida.json` (también `csv`, `txt`,
  `vcf` para importar en el móvil). Si va tras un filtro, exporta solo
  ese filtro: `--categoria Deportes --exportar vcf deportes.vcf`.
- **Errores**: sin resultados sale con código `1`; opción desconocida,
  con código `2`. Útil en scripts.

## Paso 4. Probar que funciona

```bash
bash tests/probar.sh        # Linux: compila y hace ~20 comprobaciones
./paginas-amarillas-gijon.sh --probar   # prueba interna rápida
```

En Windows: `buscar-gijon.cmd --probar` debe terminar en
`PRUEBA: 11/11 checks OK`. Si algo falla, revisa el Paso 1.

## Paso 5. Compilar desde el código (para curiosos/desarrolladores)

```bash
bash scripts/compilar.sh    # genera dist/PaginasAmarillasGijon.jar y el .exe win-x64
bash scripts/crear_release.sh 1.0.0   # crea el zip de release con sumas SHA256
```

- Java: `javac -encoding UTF-8 -d java java/PaginasAmarillasGijon.java`
  (un solo fichero, sin dependencias).
- .NET: `dotnet publish dotnet/PaginasAmarillasAytoGijon/... -r win-x64`.

## Paso 6. Actualizar los datos

Edita `datos_contactos.csv` con cualquier editor de texto respetando
los `;` y el orden de columnas:
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;...`.
Después vuelve a ejecutar `--probar`. **Verifica cada cambio en
https://www.gijon.es** (directorio y «Teléfonos de interés»): los
cargos municipales cambian tras cada elección.

## Paso 7. Espejo GitHub ⇄ GitLab (si colaboras)

El repositorio se refleja automáticamente entre GitHub y GitLab en
ambas direcciones (workflows y CI incluidos). En local:

```bash
bash scripts/mirror_push.sh     # sube la rama actual a ambos lados
bash scripts/mirror_sync.sh     # sincroniza en ambos sentidos
```

Detalle completo: `docs/MIRROR_VERIFICACION.md`.

## Resumen de una línea

Linux: `./paginas-amarillas-gijon.sh --buscar movilidad` ·
Windows: `buscar-gijon.cmd --buscar movilidad` ·
Prueba: `--probar` · Datos oficiales: https://www.gijon.es
