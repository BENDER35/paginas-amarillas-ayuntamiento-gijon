# Verificación del espejo bidireccional GitHub ⇄ GitLab

Proyecto: **Páginas Amarillas del Ayuntamiento de Gijón**
GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-gijon ·
GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-gijon

## Mecanismos automáticos configurados

1. **GitHub → GitLab (inmediato):** workflow `.github/workflows/mirror-a-gitlab.yml`
   en cada push; usa el secreto `GITLAB_MIRROR_TOKEN` y hace `git push --mirror`.
2. **GitLab → GitHub (inmediato):** job `mirror-a-github` en `.gitlab-ci.yml`;
   usa la variable de CI `GITHUB_TOKEN` (enmascarada) y hace `git push --mirror`.
3. **GitLab → GitHub (programado, cada 15 min):** workflow
   `.github/workflows/espejo-gitlab-a-github-programado.yml`. Solo refleja
   referencias en las que GitLab va por delante (fast-forward). Cubre el caso
   de que la cuota de runners de GitLab CI esté agotada (fallo
   `ci_quota_exceeded` observado en las pipelines de este proyecto el
   2026-12-10: los tres jobs —test-java, test-dotnet y mirror-a-github—
   se bloquearon por cuota antes de arrancar, ajeno al código).
4. **En local:** `scripts/mirror_sync.sh` (bidireccional; fusiona si divergen)
   y `scripts/mirror_push.sh` (subir la rama actual a ambos).

Como espejar referencias no crea commits nuevos, los dos espejos no forman bucles.

> Nota sobre secretos: se reutilizan los tokens ya autenticados de las cuentas
> (`gh` para GitHub, `glab` para GitLab). Para rotarlos: crea un PAT en GitLab
> (scopes `api`, `write_repository`) y un PAT en GitHub (scope `repo`) y
> sustituye los valores de `GITLAB_MIRROR_TOKEN` y `GITHUB_TOKEN`.

## Pruebas realizadas (2026-12-10)

- [x] **GitHub → GitLab:** push inicial a ambos; la acción
      `Mirror GitHub -> GitLab` (run 48651196519) terminó en *success*.
- [x] **GitLab → GitHub:** commit `7fd3a45` creado y subido **solo a GitLab**;
      el espejo programado (run 48651397880, *success*, lanzado también a mano
      con `workflow_dispatch`) lo reflejó en GitHub:
      `origin/main == gitlab/main == 7fd3a45`. Ese commit de prueba se retiró
      después con un commit normal publicado en ambos lados.
- [x] **CI de GitLab:** pipelines #3182827098 (main) y #3182827112 (tag v1.0.0)
      en *failed* por `failure_reason: ci_quota_exceeded` (jobs sin runner,
      sin ejecutar código). Las mismas pruebas pasan en local
      (`bash tests/probar.sh` → TODO CORRECTO) y el job `mirror-a-github`
      queda listo para cuando la cuota de runners se renueve; hasta
      entonces actúa el espejo programado.
- [x] **Pruebas del programa:** `bash tests/probar.sh` → TODO CORRECTO
      (Java 17 checks + .NET 6 checks; el `.exe` de Windows además se ejecutó
      con Wine: `--probar` 11/11, exit 0).
- [x] **Release:** https://github.com/BENDER35/paginas-amarillas-ayuntamiento-gijon/releases/tag/v1.0.0
      con `PaginasAmarillasAytoGijon-v1.0.0.zip` y su `.sha256`.

## Resultado

Ambos repositorios quedan idénticos en cada `main`/tag tras cada espejo;
verificado en los dos sentidos el 2026-12-10.
