# Library Management — вариант 3

## Быстрый запуск на Debian

1. Установите Ruby 3.3.0 через rbenv, Rails 7.1.6, PostgreSQL и системные зависимости (`libpq-dev`, `build-essential`, `libvips`/ImageMagick для обработки изображений).
2. Следуйте `RoR_1_practice.pdf`: на Debian создайте роль командой `sudo -u postgres createuser --superuser student`. Если имя Linux-пользователя отличается, задайте `PGUSER=student`. Для TCP-подключения дополнительно задайте `PGHOST` и `PGPASSWORD`.
3. Из корня комплекта запустите скрипт. Он создаст реальное Rails-приложение в подкаталоге `library_management_app`, установит зависимости, вызовет генераторы Devise/Active Storage, скопирует исходники и подготовит базу:

```bash
./bootstrap_project.sh
cd library_management_app
rails test
rails server
```

Скрипт требует именно Rails 7.1.6 и не запускается, если в системе другая версия.

Откройте `http://localhost:3000`.

## Учётные записи из seeds

- Библиотекарь: `librarian@example.test` / `Library123!`
- Читатель: `reader@example.test` / `Library123!`



