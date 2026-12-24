# Pro10. Настоящий CI: GitHub Actions

`publish.yml` — workflow на `push` в `main`: готовит `myapp`, пакует `tar -czf`, публикует в Artifactory через `curl -T` с `${{ secrets.ART_USER }}`, `${{ secrets.ART_PASSWORD }}`, `${{ secrets.ART_URL }}` и проверяет `HTTP 201`.

В `pro10-ci.txt` — письменный ответ про отличия CI от локального запуска (`publish.sh`).
