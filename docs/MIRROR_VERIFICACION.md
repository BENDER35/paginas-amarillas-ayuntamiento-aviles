# Verificación del espejo bidireccional GitHub ⇄ GitLab

Proyecto: **Páginas Amarillas del Ayuntamiento de Avilés**
GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-aviles ·
GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-aviles

## Mecanismos automáticos configurados

1. **GitHub → GitLab (inmediato):** workflow `.github/workflows/mirror-a-gitlab.yml`
   en cada push; usa el secreto `GITLAB_MIRROR_TOKEN` y hace `git push --mirror`.
2. **GitLab → GitHub (inmediato):** job `mirror-a-github` en `.gitlab-ci.yml`;
   usa la variable de CI `GITHUB_TOKEN` y hace `git push --mirror`.
3. **GitLab → GitHub (programado, cada 15 min):** workflow
   `.github/workflows/espejo-gitlab-a-github-programado.yml`. Solo refleja
   referencias en las que GitLab va por delante (fast-forward); si una rama
   diverge no toca nada. Cubre el caso de que la cuota de runners de GitLab CI
   esté agotada.
4. **En local:** `scripts/mirror_sync.sh` (bidireccional; fusiona si divergen) y
   `scripts/mirror_push.sh` (subir la rama actual a ambos).

Como espejar referencias no crea commits nuevos, los dos espejos no forman bucles.

> Nota sobre secretos: los valores de `GITLAB_MIRROR_TOKEN` (GitHub) y
> `GITHUB_TOKEN` (GitLab) se han cargado desde las cuentas ya autenticadas
> (`glab`/`gh`) sin exponerlos en el repositorio. Para rotarlos: crea un PAT en
> GitLab (scopes `api`, `write_repository`) y un PAT en GitHub (scope `repo`) y
> sustituye los valores en los ajustes de CI de cada plataforma.

## Pruebas realizadas (2026-12-10)

- [x] **Pruebas del programa:** `bash tests/probar.sh` → TODO CORRECTO
      (Java 18 checks + .NET 6 checks externos; pruebas internas Java 12/12 y
      .NET 11/11). El `.exe` de Windows además se ejecutó con Wine: `--probar` 11/11, exit 0.
- [x] **GitHub → GitLab:** commit `e571d2b` (`test automatic mirror`) subido solo a
      GitHub; la acción `Mirror GitHub -> GitLab` terminó en *success* (5 s) y
      `origin/main == gitlab/main == e571d2b8846a325795092bfcdabe10271fd326a1`.
- [x] **GitLab → GitHub:** commit `6247111` (`test mirror GL to GH`) subido solo a
      GitLab. La pipeline de GitLab CI de ese commit falló por `ci_quota_exceeded`
      (los tres jobs, incluida `mirror-a-github`, bloqueados por cuota de runners,
      ajeno al código), pero el workflow programado `Espejo GitLab -> GitHub
      (programado)` —lanzado manualmente con *workflow_dispatch*— lo reflejó en
      GitHub en *success* (5 s): `origin/main == gitlab/main ==
      6247111fbe3161a180214f4fc44738bb89a1a13a`. El job `mirror-a-github` de
      `.gitlab-ci.yml` queda listo para cuando la cuota se renueve; el workflow
      programado (cada 15 min) cubre el espejo mientras tanto.
- [x] **Sincronización local:** `scripts/mirror_sync.sh --dry-run` →
      «Ya están sincronizados» (ambos SHA iguales).

## Resultado

Confirmado el 2026-12-10: espejo bidireccional automático operativo en ambos
sentidos (GitHub Actions en el acto para GitHub → GitLab; workflow programado
cada 15 min + job de GitLab CI para GitLab → GitHub). Sin bucles: ningún job
crea commits nuevos. Ambos repos quedan idénticos en `6247111` tras las pruebas;
el presente registro se publica después en ambos lados con `scripts/mirror_push.sh`.
