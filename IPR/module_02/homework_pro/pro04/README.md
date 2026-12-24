# Pro04. Права доступа

Создан пользователь `developer` и permission `myapp-dev` на `myapp-local` с правами Read и Deploy/Cache, без Delete/Overwrite.

В `pro04-permissions.txt` — проверка: загрузка под `developer` даёт `201`, удаление под `developer` — `403`, уборка под `admin` — `204`. Там же ответ про принцип наименьших привилегий для CI.
