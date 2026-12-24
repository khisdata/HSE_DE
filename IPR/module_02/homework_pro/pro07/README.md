# Pro07. Virtual-репозиторий: один URL поверх всего

Создан Maven virtual-репозиторий `myapp-all`, в него включён `maven-central` (тип `myapp-local` — Generic, поэтому в Maven virtual он не входит).

В `pro07-virtual.txt` — код `200` при скачивании `junit-4.13.2.jar` через `myapp-all` и ответ про порядок поиска и dependency confusion.
