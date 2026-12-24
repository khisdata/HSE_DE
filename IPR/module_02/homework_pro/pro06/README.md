# Pro06. Remote-репозиторий: кэш для внешнего мира

Создан Maven remote-репозиторий `maven-central` с URL `https://repo1.maven.org/maven2`. Дважды скачан `junit-4.13.2.jar`: первый запрос идёт наружу, второй отдаётся из кэша.

В `pro06-remote.txt` — время первого и второго скачивания и ответ про отличие remote от local. Скриншот кэша в дереве — `cache-screenshot.png`.
