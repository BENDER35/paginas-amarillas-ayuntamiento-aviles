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
- [ ] **GitHub → GitLab:** pendiente en el momento del commit inicial; ver resultado abajo.
- [ ] **GitLab → GitHub:** pendiente; ver resultado abajo.
- [ ] **Sincronización local:** `scripts/mirror_sync.sh --dry-run`.

## Resultado

Pendiente de completar tras la primera sincronización (se actualiza en el commit
siguiente, publicado en ambos lados).
