# Didactic guide — Gijón City Council Yellow Pages

This guide teaches you, **step by step and with no prior knowledge**,
how to install, use and test the program on Windows and Linux.
If you only want to use it, jump to Step 3.

## Step 0. What you get

A console search tool with 36 records: the mayor (Carmen Moriyón
Entrialgo, 2023-2027), deputy mayors, departments (Mobility, Culture,
Sport, Finance, Urban Planning, Safety…), Local Police, Firefighters,
Civil Protection, municipal foundations and municipal companies
(EMTUSA, EMULSA, EMA, Impulsa, Divertia, Cegisa…). All the content
lives in a single readable file: `datos_contactos.csv`.

## Step 1. Requirements

| System | What you need | How to check |
|---|---|---|
| Linux | Java 17 or newer | `java -version` in a terminal |
| Windows | .NET 10 **or** the pre-built `.exe` from the release | `dotnet --version` in CMD/PowerShell |

On Linux without Java: `sudo apt install default-jdk`.
If Windows complains about the .NET runtime, install “Microsoft .NET
Desktop Runtime” from https://dotnet.microsoft.com/download .

## Step 2. Unzip and place the files

1. Unzip (`PaginasAmarillasAytoGijon-v1.0.0.zip`) into a folder, e.g.
   `~/Documents/paginas-amarillas-ayuntamiento-gijon`.
2. **Do not separate** `datos_contactos.csv` from the executables: the
   program looks for it next to itself (also in parent folders, or via
   `--csv PATH`, or the `PAGINAS_GIJON_CSV` environment variable).
   If it is missing, a minimal built-in dataset is used.

## Step 3. Daily use (the important part)

### Linux (Java)

```bash
./paginas-amarillas-gijon.sh --listar                 # everything (36 records)
./paginas-amarillas-gijon.sh --buscar movilidad       # text in any field
./paginas-amarillas-gijon.sh --persona "Moriyon"      # by person or role
./paginas-amarillas-gijon.sh --categoria Deportes     # by category
./paginas-amarillas-gijon.sh --telefono 985181100     # by phone
./paginas-amarillas-gijon.sh --detalle 18             # record 18 (Local Police)
```

### Windows (.NET)

```bat
buscar-gijon.cmd --listar
buscar-gijon.cmd --buscar bomberos
buscar-gijon.cmd --persona "Pelayo Barcia"
```

Or directly: `PaginasAmarillasAytoGijon.exe --buscar cultura`.

### Handy tricks

- **Accents are optional**: `Moriyon`, `movilidad`, `DEPORTES` all work.
  Search ignores case and accents.
- **No options = menu**: 1 list · 2 search text · 3 category ·
  4 person · 5 phone · 0 exit.
- **Export**: `--exportar json out.json` (also `csv`, `txt`, `vcf` for
  your phone contacts). After a filter it exports only that filter:
  `--categoria Deportes --exportar vcf deportes.vcf`.
- **Exit codes**: `1` = no results, `2` = unknown option/error.

## Step 4. Verify it works

```bash
bash tests/probar.sh        # Linux: builds and runs ~20 checks
./paginas-amarillas-gijon.sh --probar   # quick built-in test
```

On Windows `buscar-gijon.cmd --probar` should end with
`PRUEBA: 11/11 checks OK`. If it fails, check Step 1.

## Step 5. Build from source (for the curious)

```bash
bash scripts/compilar.sh               # dist/PaginasAmarillasGijon.jar + win-x64 .exe
bash scripts/crear_release.sh 1.0.0    # release zip with SHA256 sums
```

- Java: `javac -encoding UTF-8 -d java java/PaginasAmarillasGijon.java`
  (single file, no dependencies).
- .NET: `dotnet publish dotnet/PaginasAmarillasAytoGijon/... -r win-x64`.

## Step 6. Update the data

Edit `datos_contactos.csv` in any text editor, keeping the `;`
separators and column order:
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;...`.
Then run `--probar` again. **Verify every change at
https://www.gijon.es**: municipal roles change after each election.

## Step 7. GitHub ⇄ GitLab mirror (if you contribute)

The repository mirrors automatically between GitHub and GitLab in both
directions. Locally:

```bash
bash scripts/mirror_push.sh     # push current branch to both sides
bash scripts/mirror_sync.sh     # two-way sync
```

Full details: `docs/MIRROR_VERIFICACION.md`.

## One-line summary

Linux: `./paginas-amarillas-gijon.sh --buscar movilidad` ·
Windows: `buscar-gijon.cmd --buscar movilidad` ·
Test: `--probar` · Official data: https://www.gijon.es
