# Avileseko Udalaren Orri Horiak

Kontsolako bilatzailea Avileseko Udalaren **harremanetarako datuak eta erreferentziazko
pertsonak** aurkitzeko: Alkateetza, Tokiko Gobernu Batzordea eta bere zinegotziordetzak,
udal talde politikoak, OAR erregistro bulegoak, funtsezko zerbitzuak (112, Udaltzaingoa,
Suhiltzaileak), kultura, kirola, gizarte zerbitzuak, turismoa, hezkuntza, berdintasuna,
etxebizitza eta zerbitzu publikoak/enpresak (Aguas de Avilés, Niemeyer zentroa…).

> ⚠️ **Egiaztatu datuak beti webgune ofizialean** ([aviles.es](https://aviles.es) /
> [egoitza elektronikoa](https://sedeelectronica.aviles.es)) erabilera ofizialaren aurretik.
> Erregistroek `fuente` (iturria) zutabea dute (telefonia-gidalerroa eta orri ofizialak
> 2026-12-10ean kontsultatuak). Ez du daturik pertsonal pribaturik: soilik kargu
> publikoak, zentralitako/zerbitzuetako telefonoak eta webgune instituzionalak.

🌐 Hizkuntzak: [Español](README.md) · [English](README_english.md) · [Euskera](README_euskera.md) · [Bable/asturianu](README_bable.md)
📖 Gida didaktikoa: [Español](Guia_espanol.md) · [English](Guia_english.md) · [Euskera](Guia_euskera.md) · [Bable](Guia_bable.md)

## Bi bertsio, datu berdinak

| Plataforma | Teknologia | Karpeta | Bertsioaren exekutagarria |
|---|---|---|---|
| **Linux** | Java 17+ (OpenJDK 25ekin probatua) | `java/` | `PaginasAmarillasAviles.jar` |
| **Windows** | C# / .NET 10 | `dotnet/PaginasAmarillasAytoAviles/` | `PaginasAmarillasAytoAviles.exe` (win-x64) |

Biek **fitxategi bera** irakurtzen dute: `datos_contactos.csv` (puntu eta koma, UTF-8).
Datu bat behin zuzentzen duzu, eta bi programek ikusten dute.

## Erabilera azkarra

**Linux (Java)**
```bash
./paginas-amarillas-aviles.sh                  # menu interaktiboa
./paginas-amarillas-aviles.sh --listar
./paginas-amarillas-aviles.sh --buscar movilidad
```

**Windows (.NET)**
```bat
buscar-aviles.cmd                               :: menu interaktiboa
buscar-aviles.cmd --buscar movilidad
PaginasAmarillasAytoAviles.exe --persona "Marivi Monteserin"
```

**Azentuak aukerakoak dira**: `aviles`, `policia`, `informacion` hitzek Avilés, Policía
eta información aurkitzen dituzte berdintsu (bilaketa normalizatua).

## Aukerak (berdinak Java-n eta .NET-en)

```
(aukerarik gabe)        Menu interaktiboa
--listar | -l           Harreman guztiak zerrendatu
--buscar <testua> | -b  Eremu guztietan bilatu
--categoria <testua>    Kategoria/motaren arabera iragazi (Deportes, Cultura…)
--persona <testua>      Erreferentziazko pertsona edo karguaren arabera bilatu
--telefono <testua>     Telefonoaren arabera bilatu (adib.: 985)
--detalle <id>          Erregistro bat bere zenbakiz erakutsi
--exportar <fmt> <bidea> Emaitza esportatu: txt | csv | json | vcf (kontaktu-txartela)
--csv <bidea>           Beste datu-fitxategi bat erabili
--probar | --test       Barne-proba automatikoa (PASS/FAIL)
--version | -v          Bertsioa
--ayuda | -h            Laguntza
```

Irteera-kodeak: `0` ✅ aurkitua · `1` 🔍 emaitzarik gabe · `2` ❌ erabilera-errorea.
Scriptetan erabilgarria: `programa --buscar turismo || echo "ez dago"`.

## Iturritik konpilatu

```bash
bash scripts/compilar.sh     # dist/PaginasAmarillasAviles.jar eta win-x64 .exe sortzen ditu
bash tests/probar.sh         # proba-bateria osoa (Java + .NET)
```

## Egitura

```
datos_contactos.csv                  Datuak (iturri bakarra, eskuz editagarria)
java/PaginasAmarillasAviles.java     Linux bertsioa (fitxategi bakarra, mendekotasunik gabe)
dotnet/PaginasAmarillasAytoAviles/   Windows bertsioa (.NET 10, C# kontsola)
paginas-amarillas-aviles.sh          Linux abiarazlea
buscar-aviles.cmd / .ps1             Windows abiarazleak
scripts/compilar.sh                  Bi bertsioak konpilatzen ditu
scripts/mirror_push.sh / mirror_sync.sh  GitHub ⇄ GitLab ispilu
tests/probar.sh                      Proba automatikoak
.github/workflows/mirror-a-gitlab.yml, .gitlab-ci.yml   CI ispilu automatikoa
```

## GitHub ⇄ GitLab ispilu (automatikoa, noranzko bikoa)

- 🌐 GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-aviles
- 🦊 GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-aviles
- Alde bateko push bakoitza bestera islatzen da `git push --mirror` erabiliz (GitHub
  Actions eta GitLab CI). Erreferentziak islatzeak **ez du commit berririk sortzen**,
  beraz ez dago begiztarik.
- Tokian tokiko: `scripts/mirror_sync.sh` bi noranzkoetan sinkronizatzen du (dibergente
  bada, fusionatzen du).
- Xehetasunak, beharrezko sekretuak eta egiaztapena: ikusi `Guia_euskera.md` §9 eta `docs/MIRROR_VERIFICACION.md`.

## Harreman bat gehitu edo zuzendu

Editatu `datos_contactos.csv` testu-editore batekin (zutabeak `;` bidez banatuta):
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente`
Gorde UTF-8an eta listo: bi bertsioek berehala ikusiko dute. Ikusi gida §6.

## Lizentzia

MIT — ikusi `LICENSE`. Herritarrei laguntzeko proiektua; ez da Avileseko Udalaren
produktua. Izen instituzionala bere titularrena da.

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
