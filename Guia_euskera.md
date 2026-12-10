# Gida didaktikoa — Gijongo Udalaren Orri Horiak

Gida honek **urratsez urrats eta aurreko ezagutzarik gabe** irakasten
dizu programa Windows-en eta Linux-en instalatzen, erabiltzen eta
probatzen. Erabili besterik nahi baduzu, joan 3. urratsera.

## 0. urratsa. Zer lortzen duzun

Kontsola-bilatzailea 36 erregistroekin: alkatesa (Carmen Moriyón
Entrialgo, 2023-2027), alkateordeak, sailak (Mugikortasuna, Kultura,
Kirola, Ogasuna, Hirigintza, Segurtasuna…), Udaltzaingoa,
Suhiltzaileak, Babes Zibila, udal fundazioak eta udal enpresak
(EMTUSA, EMULSA, EMA, Impulsa, Divertia, Cegisa…). Eduki guztia
fitxategi bakar irakurgarri batean dago: `datos_contactos.csv`.

## 1. urratsa. Baldintzak

| Sistema | Behar duzuna | Nola egiaztatu |
|---|---|---|
| Linux | Java 17 edo berriagoa | `java -version` terminalean |
| Windows | .NET 10 **edo** release-ko `.exe` aurrekonpilatua | `dotnet --version` CMD/PowerShell-en |

Linux-en Java ez baduzu: `sudo apt install default-jdk`.
Windows-ek .NET runtime-a eskatzen badizu, instalatu «Microsoft .NET
Desktop Runtime» helbidean: https://dotnet.microsoft.com/download .

## 2. urratsa. Deskonprimitu eta jarri fitxategiak

1. Deskonprimitu zip-a (`PaginasAmarillasAytoGijon-v1.0.0.zip`)
   karpeta batean, adibidez
   `~/Documentos/paginas-amarillas-ayuntamiento-gijon`.
2. **Ez bereizi** `datos_contactos.csv` exekutagarrietatik: programa
   bere ondoan bilatzen du (goiko karpetetan ere bai, edo `--csv BIDEA`
   aukerarekin, edo `PAGINAS_GIJON_CSV` ingurune-aldagaiarekin).
   Aurkitzen ez badu, barneko oinarrizko datuak erabiltzen ditu.

## 3. urratsa. Eguneroko erabilera (garrantzitsuena)

### Linux (Java)

```bash
./paginas-amarillas-gijon.sh --listar                 # dena (36 erregistro)
./paginas-amarillas-gijon.sh --buscar movilidad       # testua edozein eremutan
./paginas-amarillas-gijon.sh --persona "Moriyon"      # pertsona edo karguaren arabera
./paginas-amarillas-gijon.sh --categoria Deportes     # kategoriaren arabera
./paginas-amarillas-gijon.sh --telefono 985181100     # telefonuaren arabera
./paginas-amarillas-gijon.sh --detalle 18             # 18. fitxa (Udaltzaingoa)
```

### Windows (.NET)

```bat
buscar-gijon.cmd --listar
buscar-gijon.cmd --buscar bomberos
buscar-gijon.cmd --persona "Pelayo Barcia"
```

Edota zuzenean: `PaginasAmarillasAytoGijon.exe --buscar cultura`.

### Jakin beharreko trikimailuak

- **Azentuak aukerakoak dira**: `Moriyon`, `movilidad`, `DEPORTES`
  berdinak dira. Bilaketak maiuskulak eta azentuak alde batera uzten ditu.
- **Aukerarik gabe = menua**: 1 zerrendatu · 2 bilatu testua ·
  3 kategoria · 4 pertsona · 5 telefonoa · 0 atera.
- **Esportatu**: `--exportar json atera.json` (baita `csv`, `txt`,
  `vcf` ere, mugikorreko kontaktuak). Iragazki baten ondoren
  iragazki hura bakarrik esportatzen du:
  `--categoria Deportes --exportar vcf deportes.vcf`.
- **Irteera-kodeak**: `1` = emaitzarik ez, `2` = aukera ezezaguna/errorea.

## 4. urratsa. Dena ondo doala egiaztatu

```bash
bash tests/probar.sh        # Linux: konpilatu eta ~20 egiaztapen
./paginas-amarillas-gijon.sh --probar   # barneko proba azkarra
```

Windows-en `buscar-gijon.cmd --probar` honela amaitu behar da:
`PRUEBA: 11/11 checks OK`. Huts egiten badu, berrikusi 1. urratsa.

## 5. urratsa. Kode-iturritik konpilatu (jakin-mintsua bazara)

```bash
bash scripts/compilar.sh               # dist/PaginasAmarillasGijon.jar + win-x64 .exe
bash scripts/crear_release.sh 1.0.0    # release zip-a SHA256 baturarekin
```

- Java: `javac -encoding UTF-8 -d java java/PaginasAmarillasGijon.java`
  (fitxategi bakarra, mendekotasunik gabe).
- .NET: `dotnet publish dotnet/PaginasAmarillasAytoGijon/... -r win-x64`.

## 6. urratsa. Datuak eguneratu

Editatu `datos_contactos.csv` edozein testu-editorekin, `;`
bereizgailuak eta zutabeen ordena errespetatuz:
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;...`.
Gero exekutatu berriro `--probar`. **Egiaztatu aldaketa guztiak
helbidean: https://www.gijon.es**: udal karguak hauteskunde bakoitzaren
ondoren aldatzen dira.

## 7. urratsa. GitHub ⇄ GitLab ispilua (laguntzen baduzu)

Biltegia automatikoki ispilatzen da GitHub eta GitLab artean bi
norabideetan. Tokian tokiko:

```bash
bash scripts/mirror_push.sh     # igo uneko adarra bi aldeetara
bash scripts/mirror_sync.sh     # bi norabideko sinkronizazioa
```

Xehetasun osoa: `docs/MIRROR_VERIFICACION.md`.

## Laburpen bat lerroan

Linux: `./paginas-amarillas-gijon.sh --buscar movilidad` ·
Windows: `buscar-gijon.cmd --buscar movilidad` ·
Proba: `--probar` · Datu ofizialak: https://www.gijon.es
