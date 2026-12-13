# Páxines Amarilles del Conceyu d'Avilés

Buscador de consola pa llocalizar los **datos de contautu y persones de referencia** del
Conceyu d'Avilés: Alcaldía, Xunta de Gobiernu Llocal y les sos conceyalíes delegaes,
grupos políticos municipales, OAR y rexistru, servicios esenciales (112, Policía Llocal,
Bomberos), cultura, deporte, servicios sociales, turismu, educación, igualdá, vivienda
y empreses/servicios públicos (Aguas de Avilés, Centru Niemeyer…).

> ⚠️ **Verifica siempre los datos na páxina oficial** ([aviles.es](https://aviles.es) /
> [sede electrónica](https://sedeelectronica.aviles.es)) enantes d'un usu oficial.
> Los rexistros inclúin la columna `fuente` (llistín telefónicu y páxines oficiales
> consultaes el 2026-12-10). Nun contién datos personales privaos: solo cargos públicos,
> teléfonos de centralina/servicios y páxines institucionales.

🌐 Idiomes: [Español](README.md) · [English](README_english.md) · [Euskera](README_euskera.md) · [Bable/asturianu](README_bable.md)
📖 Guía didáctica: [Español](Guia_espanol.md) · [English](Guia_english.md) · [Euskera](Guia_euskera.md) · [Bable](Guia_bable.md)

## Dos versiones, mesmos datos

| Plataforma | Teunoloxía | Carpeta | Executable na release |
|---|---|---|---|
| **Linux** | Java 17+ (probáu con OpenJDK 25) | `java/` | `PaginasAmarillasAviles.jar` |
| **Windows** | C# / .NET 10 | `dotnet/PaginasAmarillasAytoAviles/` | `PaginasAmarillasAytoAviles.exe` (win-x64) |

Dambes versiones lleen el **mesmu** ficheru `datos_contactos.csv` (puntu y coma, UTF-8),
asina que corrixes un datu una vegada y val pa dambos programes.

## Usu rápidu

**Linux (Java)**
```bash
./paginas-amarillas-aviles.sh                  # menú interactivu
./paginas-amarillas-aviles.sh --listar
./paginas-amarillas-aviles.sh --buscar movilidad
```

**Windows (.NET)**
```bat
buscar-aviles.cmd                               :: menú interactivu
buscar-aviles.cmd --buscar movilidad
PaginasAmarillasAytoAviles.exe --persona "Marivi Monteserin"
```

**Ensin acentos tamién funciona**: `aviles`, `policia`, `informacion` atopen Avilés,
Policía ya información igual (busca normalizada).

## Opciones (idéntiques en Java y .NET)

```
(ensin opciones)         Menú interactivu
--listar | -l           Llistar tolos contautos
--buscar <testu> | -b   Buscar en tolos campos
--categoria <testu>     Filtrar por categoría/tipu (Deportes, Cultura, Servicio esencial…)
--persona <testu>       Buscar por persona de referencia o cargu
--telefono <testu>      Buscar por telefónu (ex.: 985)
--detalle <id>          Amosar un rexistru pol so númberu
--exportar <fmt> <ruta> Exportar el resultáu: txt | csv | json | vcf (tarxeta de contautos)
--csv <ruta>            Usar otru ficheru de datos
--probar | --test       Prueba automática interna (PASS/FAIL)
--version | -v          Versión
--ayuda | -h            Ayuda
```

Códigos de salida: `0` ✅ atopáu · `1` 🔍 ensin resultaos · `2` ❌ error d'usu.
Ideal pa scripts: `programa --buscar turismo || echo "nun ta"`.

## Compilar dende'l códigu fonte

```bash
bash scripts/compilar.sh     # xenera dist/PaginasAmarillasAviles.jar y el .exe win-x64
bash tests/probar.sh         # batería completa de pruebes (Java + .NET)
```

## Estructura

```
datos_contactos.csv                  Datos (fonte única, editable a mano)
java/PaginasAmarillasAviles.java     Versión Linux (un solu ficheru, ensin dependencies)
dotnet/PaginasAmarillasAytoAviles/   Versión Windows (.NET 10, consola C#)
paginas-amarillas-aviles.sh          Llanzador Linux
buscar-aviles.cmd / .ps1             Llanzadores Windows
scripts/compilar.sh                  Compilación de dambes versiones
scripts/mirror_push.sh / mirror_sync.sh  Espeyu GitHub ⇄ GitLab
tests/probar.sh                      Pruebes automátiques
.github/workflows/mirror-a-gitlab.yml, .gitlab-ci.yml   Espeyu automáticu en CI
```

## Espeyu GitHub ⇄ GitLab (bidireccional automáticu)

- 🌐 GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-aviles
- 🦊 GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-aviles
- Cada push nun llau refléxase nel otru con `git push --mirror` (GitHub Actions
  y GitLab CI). Como espeyar referencies **nun crea commits nuevos**, nun hai bucles.
- En local: `scripts/mirror_sync.sh` sincroniza en dambes direuciones (fusiona si diverxen).
- Detalle, secretu necesarios y verificación: ver `Guia_bable.md` §9 y `docs/MIRROR_VERIFICACION.md`.

## Amestar o corrixir un contautu

Edita `datos_contactos.csv` con un editor de testu (columnes dixebraes por `;`):
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente`
Guarda en UTF-8 y llistu: dambes versiones véenlu al intre. Ver la guía §6.

## Llicencia

MIT — ver `LICENSE`. Proyeutu ciudadanu d'ayuda; nun ye un productu oficial del
Conceyu d'Avilés. Marques y nomes institucionales pertenecen a los sos titulares.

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
