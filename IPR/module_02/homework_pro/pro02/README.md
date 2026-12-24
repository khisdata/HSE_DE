# Pro02. Скрипт публикации

`pro02-publish.sh` упаковывает `myapp` в `myapp-<версия>.tar.gz`, загружает в `myapp-local/myapp/<версия>/` и проверяет `HTTP 201`, затем скачивает файл обратно и сравнивает SHA-256. Пароль берётся из `ART_PASSWORD`.

Запуск: `export ART_PASSWORD=... && ./pro02-publish.sh 1.1.0`  
В `pro02-publish.txt` — успешный прогон: `HTTP 201`, совпадение SHA-256, `EXIT_CODE=0`.
