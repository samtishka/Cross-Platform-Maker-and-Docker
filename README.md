# Cross-platform Docker & Makefile (DevOps Task)

Цей проєкт виконано в рамках курсу DevOps.  
Мета – підготувати `Makefile` та `Dockerfile` для збірки та тестування Go-коду на різних платформах та архітектурах (Linux, macOS, Windows, amd64, arm64) **без використання `docker buildx`**.

---

## ✅ Вимоги завдання

- Використати **Dockerfile** на базі образу:  
  `quay.io/projectquay/golang`

- Написати **Makefile** з обовʼязковими цілями:
  - `image` — збірка Docker-образу під платформу / архітектуру хоста  
  - `clean` — видалення образу `docker rmi <IMAGE_TAG>`

- Збірка коду має працювати на:
  - Linux / macOS / Windows  
  - amd64 та arm64

## ⚙️ Використання Makefile

| Команда          | Опис |
|------------------|------|
| `make linux`     | Збірка бінарника для Linux (amd64) |
| `make darwin`    | Збірка для macOS (arm64) |
| `make windows`   | Збірка для Windows (amd64) |
| `make build`     | Збірка під ОС/архітектуру хоста |
| `make test`      | Запуск юніт-тестів |
| `make image`     | **Docker build** для поточної платформи |
| `make clean`     | Видалити Docker-образ (`docker rmi`) |

Після `make linux` бінарники потрапляють у директорію `dist/`:
