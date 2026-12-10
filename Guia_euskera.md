# Gida didaktikoa — Avileseko Udalaren Orri Horiak

Hasteko pertsonentzat urratsez urratseko gida. Azkenean ariketak 🧪 eta arazoen
konponbide-taula 🔧 dituzu. Beste bertsioak: [Español](Guia_espanol.md) ·
[English](Guia_english.md) · [Bable](Guia_bable.md).

---

## 1. Zer da programa hau?

Avileseko Udalaren **telefono-agenda bat kontsolan** da. Dozenaka web-orri ireki beharrean,
hitz bat idazten duzu (`movilidad`, `deportes`, izen bat…) eta berehala erakusten dizu:
erakundea, erreferentziazko pertsona eta kargua, telefonoa, posta elektronikoa, helbidea,
weba, ordutegia eta oharrak.

- **Interneterik gabe** funtzionatzen du: datuak `datos_contactos.csv` fitxategian daude
  (44 kontaktu, 2026-12-10ean aviles.es-en kontsultatua).
- **Bi bertsio biki** daude: Java Linuxerako eta .NET (C#) Windowserako, komando
  berdinak erabiliz. Irakurri zure sistemaren atala.
- ⚠️ Datuak **publikoak eta orientagarriak** dira. Izapide ofizial baten aurretik,
  berretsi [aviles.es](https://aviles.es)-en edo [egoitza elektronikoan](https://sedeelectronica.aviles.es).
  Ez sartu inoiz datu pribaturik CSVan.

Nork gobernatzen du Udala (Tokiko Gobernu Batzordea 2023-2027, aviles.es-en arabera):
alkatea, **Mariví Monteserín Rodríguez**, da Batzordearen burua; kide delegatuak dira
Noé Vega Fernández (Giza Baliabideak, Administrazio Orokorra eta Elektronikoa,
Hirigintza Diziplina), Manuel Ángel Campa Menéndez (Hiri eta Ekonomia Garapena),
Raquel Ruiz López (Ogasuna, Turismoa, Merkataritza eta Gazteria), Pelayo García García
(Hiri Zerbitzuak, Mugikortasuna, Ingurumena eta Parte-hartzea), Yolanda Alonso Fernández
(Kultura eta Jaiak) eta Amado Agustín Medina Martínez (Gizarte Zerbitzuak eta
Lankidetza). Guztiak CSVan daude eta `--persona` erabiliz aurkitzen dira.

## 2. Baldintzak

| | Linux (Java) | Windows (.NET) |
|---|---|---|
| Behar duzu | Java 17 edo berriagoa (`java -version`) | Windows 10/11. Releaseko `.exe` erabiltzen baduzu, **ezer gehiago ez**. Konpilatzeko, .NET SDK 10 |
| Konpilatzeko | `javac` (JDKarekin dator) | `dotnet` terminalean |

Ez dakizu Java duzun? Ireki terminal bat eta idatzi `java -version`. «Command not found»
ateratzen bada, instalatu `default-jdk` paketea (Ubuntu/Debian: `sudo apt install default-jdk`)
edo erabili releaseko `.jar` Java ≥17 edozeinekin.

## 3. Instalazioa

### A aukera — deskargatutako releasea (eginen errazena)
1. Deskargatu releasearen ZIPa (`PaginasAmarillasAytoAviles-v1.0.0.zip`).
2. Deskonprimitu nonahi (adib.: `~/Documentos/paginas-amarillas-ayuntamiento-aviles`).
3. **Garrantzitsua:** utzi `datos_contactos.csv` exekutagarrien ondoan (horrela dator).

### B aukera — kodetik (GitHub/GitLab)
```bash
git clone https://github.com/BENDER35/paginas-amarillas-ayuntamiento-aviles.git
cd paginas-amarillas-ayuntamiento-aviles
bash scripts/compilar.sh        # dist/*.jar eta Windowseko .exe sortzen ditu
```

## 4. Erabilera Linuxen (Java)

```bash
./paginas-amarillas-aviles.sh                  # menu interaktiboa
./paginas-amarillas-aviles.sh --listar         # 44 fitxak ikusi
./paginas-amarillas-aviles.sh --buscar movilidad
./paginas-amarillas-aviles.sh --persona "Marivi Monteserin"
./paginas-amarillas-aviles.sh --categoria Deportes
./paginas-amarillas-aviles.sh --telefono 985
./paginas-amarillas-aviles.sh --detalle 15     # Udaltzaingoa
```
Abiarazlerik gabe: `javac -encoding UTF-8 -d java java/PaginasAmarillasAviles.java` eta gero
`java -cp java PaginasAmarillasAviles --buscar turismo`.
Jarrarekin: `java -jar dist/PaginasAmarillasAviles.jar --listar`.

## 5. Erabilera Windowsean (.NET)

```bat
buscar-aviles.cmd                              :: menu interaktiboa
buscar-aviles.cmd --buscar movilidad
buscar-aviles.ps1 --persona "Pelayo Garcia"    :: PowerShell-etik
PaginasAmarillasAytoAviles.exe --listar        :: releaseko exekutagarria
```
Kodetik: ireki terminal bat `dotnet\PaginasAmarillasAytoAviles` karpetan eta exekutatu
`dotnet run -- --buscar deportes`.

## 6. Datuak ulertzea eta editatzea (datos_contactos.csv)

Lerro bakoitza fitxa bat da; zutabeak `;` (puntu eta koma) bidez banatzen dira:
```
id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente
15;Policía Local de Avilés;Servicio esencial;Seguridad;Jefatura de Policía Local;Jefe/a;092 / 985 525 410;—;Avilés;https://aviles.es;24 h;Emergencias generales 112;aviles.es/listin-telefonico
```
Harreman bat gehitzeko: kopiatu lerro bat, aldatu `id` berri batera (45, 46…), bete eremuak
eta gorde **UTF-8an** (Bloke-oharrean/Gedit-en aukeratu «UTF-8» gordetzean). Ez erabili `;` eremu
baten barruan; erabili komak. Berehala bilatu ahal izango duzu.

Trikimailua: bilaketak **maiuskulak eta azentuak baztertzen ditu**: `AVILES` = `Avilés` = `aviles`.

## 7. Emaitzak esportatzea

```bash
./paginas-amarillas-aviles.sh --buscar Aviles --exportar json resultados.json
./paginas-amarillas-aviles.sh --categoria Cultura --exportar vcf cultura.vcf
buscar-aviles.cmd --exportar csv todos.csv
```
Formatuak: `txt` (fitxak), `csv` (kalkulu-orria), `json` (beste aplikazioetarako) eta `vcf`
(mugikorrean/helbide-liburuan inportatzen diren txartelak). Iragazki bat aurretik jartzen baduzu,
iragazki hori bakarrik esportatzen da.

## 8. Funtzionatzen duela probatzea

```bash
./paginas-amarillas-aviles.sh --probar     # barne-proba azkarra
bash tests/probar.sh                      # Java + .NET bateria osoa
```
`RESULTADO: TODO CORRECTO ✔` amaitu behar du. Windowsean `.exe`ak ere badu `--probar`
(gainera, Windowseko binarioa Wine-rekin exekutatuz egiaztatua).

## 9. GitHub ⇄ GitLab: ispilu automatiko bidirekzionala

Proiektua bi lekutan bizi da aldi berean eta **bere kabuz sinkronizatzen dira**:
GitHub (`BENDER35/paginas-amarillas-ayuntamiento-aviles`) eta GitLab
(`BENDER_5000/paginas-amarillas-ayuntamiento-aviles`).

- **Automatikoa hodeian:** GitHubera egindako push batek `.github/workflows/mirror-a-gitlab.yml`
  abiarazten du (`GITLAB_MIRROR_TOKEN` sekretua erabiltzen du) eta GitLabera egindako push
  batek `.gitlab-ci.yml`-ko `mirror-a-github` lana abiarazten du (`GITHUB_TOKEN` aldagaia).
  Biek `git push --mirror` egiten dute: adarrak eta etiketak kopiatzen dituzte **commit berririk
  sortu gabe**, beraz ez da begizta infiniturik osatzen (beste aldeak commit hori jada du).
  Gainera, `.github/workflows/espejo-gitlab-a-github-programado.yml` 15 minuturo exekutatzen da
  eta GitLabek aurreratua duena GitHubera islatzen du (fast-forward soilik; dibergente badago
  ez du ezer ukitzen). Horrela ispiluak funtzionatzen jarraitzen du GitLab CIko runneren kuota
  agortuta dagoenean ere.
- **Zure ordenagailuan:** `bash scripts/mirror_push.sh` (bi aldeetara igo) eta
  `bash scripts/mirror_sync.sh` (bidirekzionala: alde bat aurrerago badago bestera bultzatzen du;
  biek commit berriak badituzte, fusionatu eta emaitza igotzen du).
- **Klona berri batean martxan jartzea:** gehitu bi urrunekoak eta sekretuak:
  ```bash
  git remote add origin https://github.com/BENDER35/paginas-amarillas-ayuntamiento-aviles.git
  git remote add gitlab https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-aviles.git
  ```
  GitHub → Ezarpenak → *Secrets and variables → Actions*: `GITLAB_MIRROR_TOKEN`
  (GitLab tokena, `api`/`write_repository` baimenarekin).
  GitLab → Ezarpenak → *CI/CD → Variables*: `GITHUB_TOKEN` (GitHub PAT `repo` escopearekin, maskaratua).
  Sekretu bat falta bada, ispiluak ohartarazpen batekin saltatzen du (CIak ez du huts egiten).
- **Egiaztatzea:** egin commit bat alde batean, begiratu bestearen ekintza/pipelinea eta alderatu
  SHA (`git ls-remote https://github.com/…` vs `…gitlab.com/…`). Release honen egiaztapenaren
  erregistroa: `docs/MIRROR_VERIFICACION.md`.

## 10. Ariketak 🧪 (praktikatzeko)

1. Zerrendatu guztia eta zenbatu zenbat kirol instalazio dauden (`--categoria Deportes`).
2. Bilatu Mugikortasunaren erreferentziazko pertsona. Zein kargu du?
3. Bilatu `informacion` azenturik gabe. Funtzionatzen du? Zergatik?
4. Esportatu Kulturako fitxak VCFra eta inportatu zure mugikorra.
5. Gehitu praktika-harreman asmatu bat (id 99), bilatu eta gero ezabatu.
6. Egin proba-commit bat GitLaben soilik eta egiaztatu GitHubera bere kabuz iristen dela.
7. Exekutatu `--buscar zzzznoexiste`: 1 kodearekin irteten da. Erabili script bateko `if`ean.

## 11. Arazoen konponbidea 🔧

| Sintoma | Konponbidea |
|---|---|
| «java: command not found» | Instalatu JDK bat (`default-jdk`) edo erabili `.jar` dagoen Java ≥17 edozeinekin. |
| «ez da aurkitu datos_contactos.csv» | Utzi CSV exekutagarria/jarraren ondoan, edo pasa `--csv bidea`. Abiarazlea bere kabuz aurkitzen du. |
| Emaitzarik gabe | Probatu hitz laburrago bat azenturik gabe: `--buscar policia`. |
| `.exe`ak ez du irekitzen | Windows 10/11 behar duzu (win-x64). Konpilatzeko instalatu .NET SDK 10 eta erabili `buscar-aviles.cmd`. |
| Datu bat webgunean aldatu da | Editatu `datos_contactos.csv` (§6), gorde UTF-8an eta egin commit `scripts/mirror_push.sh` erabiliz. |

## 12. Pribatutasuna eta erabilera ona

aviles.es-eko gidaliberro ofizialean argitaratutako kargu publikoak eta zerbitzu/zentralita
telefonoak soilik daude. Akats bat antzematen baduzu (adibidez, zinegotzordetza baten aldaketa),
zuzen ezazu lerroa `fuente`-n URL ofiziala jarriz eta igo: ispiluak GitHubera eta GitLabera hedatuko du.
