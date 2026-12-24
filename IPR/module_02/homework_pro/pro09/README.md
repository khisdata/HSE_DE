# Pro09. pipeline.sh — мини-CI/CD

`pipeline.sh` объединяет `pro02-publish.sh` и `pro03-deploy.sh`: публикация версии → деплой последней → проверка, что `deploy/VERSION` совпадает с запрошенной версией. При ошибке падает благодаря `set -euo pipefail`.

В `pro09-pipeline.txt` — успешный прогон `./pipeline.sh 1.3.0` с итогом `OK: в продуктиве версия 1.3.0`.
