# Yellow Pages of the Avilés City Council

Command-line search tool to find **contact details and reference people** of the
Avilés City Council (Ayuntamiento de Avilés): Mayor's office, Local Governing Board
and its delegated departments, municipal political groups, registry offices (OAR),
essential services (112, Local Police, Fire Brigade), culture, sports, social
services, tourism, education, equality, housing and public services/companies
(Aguas de Avilés, Niemeyer Centre…).

> ⚠️ **Always verify the data on the official website** ([aviles.es](https://aviles.es) /
> [electronic office](https://sedeelectronica.aviles.es)) before any official use.
> Records include a `fuente` (source) column (telephone directory and official pages
> checked on 2026-12-10). It contains no private personal data: only public offices,
> switchboard/service telephone numbers and institutional websites.

🌐 Languages: [Español](README.md) · [English](README_english.md) · [Euskera](README_euskera.md) · [Bable/asturianu](README_bable.md)
📖 Teaching guide: [Español](Guia_espanol.md) · [English](Guia_english.md) · [Euskera](Guia_euskera.md) · [Bable](Guia_bable.md)

## Two versions, same data

| Platform | Technology | Folder | Executable in the release |
|---|---|---|---|
| **Linux** | Java 17+ (tested with OpenJDK 25) | `java/` | `PaginasAmarillasAviles.jar` |
| **Windows** | C# / .NET 10 | `dotnet/PaginasAmarillasAytoAviles/` | `PaginasAmarillasAytoAviles.exe` (win-x64) |

Both read the **same** `datos_contactos.csv` file (semicolon-separated, UTF-8), so you
fix a detail once and both programs see it.

## Quick use

**Linux (Java)**
```bash
./paginas-amarillas-aviles.sh                  # interactive menu
./paginas-amarillas-aviles.sh --listar
./paginas-amarillas-aviles.sh --buscar movilidad
```

**Windows (.NET)**
```bat
buscar-aviles.cmd                               :: interactive menu
buscar-aviles.cmd --buscar movilidad
PaginasAmarillasAytoAviles.exe --persona "Marivi Monteserin"
```

**Accents are optional**: `aviles`, `policia`, `informacion` match Avilés, Policía and
información just the same (normalised search).

## Options (identical in Java and .NET)

```
(no options)            Interactive menu
--listar | -l           List all contacts
--buscar <text> | -b    Search all fields
--categoria <text>      Filter by category/type (Deportes, Cultura, Servicio esencial…)
--persona <text>        Search by reference person or post
--telefono <text>       Search by telephone number (e.g. 985)
--detalle <id>          Show one record by its number
--exportar <fmt> <path> Export the result: txt | csv | json | vcf (contact card)
--csv <path>            Use another data file
--probar | --test       Internal automatic test (PASS/FAIL)
--version | -v          Version
--ayuda | -h            Help
```

Exit codes: `0` ✅ found · `1` 🔍 no results · `2` ❌ usage error.
Handy in scripts: `program --buscar turismo || echo "not found"`.

## Build from source

```bash
bash scripts/compilar.sh     # creates dist/PaginasAmarillasAviles.jar and the win-x64 .exe
bash tests/probar.sh         # full test battery (Java + .NET)
```

## Structure

```
datos_contactos.csv                  Data (single source, hand-editable)
java/PaginasAmarillasAviles.java     Linux version (single file, no dependencies)
dotnet/PaginasAmarillasAytoAviles/   Windows version (.NET 10, C# console)
paginas-amarillas-aviles.sh          Linux launcher
buscar-aviles.cmd / .ps1             Windows launchers
scripts/compilar.sh                  Builds both versions
scripts/mirror_push.sh / mirror_sync.sh  GitHub ⇄ GitLab mirror
tests/probar.sh                      Automatic tests
.github/workflows/mirror-a-gitlab.yml, .gitlab-ci.yml   Automatic CI mirror
```

## GitHub ⇄ GitLab mirror (automatic, bidirectional)

- 🌐 GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-aviles
- 🦊 GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-aviles
- A push on either side is mirrored to the other with `git push --mirror` (GitHub
  Actions and GitLab CI). Mirroring refs **creates no new commits**, so no loops.
- Locally: `scripts/mirror_sync.sh` syncs in both directions (merges if diverged).
- Details, required secrets and verification: see `Guia_english.md` §9 and `docs/MIRROR_VERIFICACION.md`.

## Add or correct a contact

Edit `datos_contactos.csv` in a text editor (columns separated by `;`):
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente`
Save as UTF-8 and that is it: both versions see it instantly. See guide §6.

## Licence

MIT — see `LICENSE`. A citizen help project; not an official product of the Avilés
City Council. Institutional names and marks belong to their owners.

<!-- email-linkedin-v1.1.0 -->
## Search by email and LinkedIn (v1.1.0, 2026-12-13)

Every database in this series supports searching by email address and by LinkedIn account. Common dependency-free tool:

```bash
python3 buscar_contactos.py --email text
python3 buscar_contactos.py --linkedin company
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

The `email_verificacion` column shows each email's status (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) and the `linkedin` column holds the verified corporate page when one exists. Per-repository detail: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
