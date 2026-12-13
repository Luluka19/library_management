# Команды для локальной проверки

Из корня комплекта:

```bash
./bootstrap_project.sh
cd library_management_app
rails test
rails routes
rails server
```

Для проверки миграций и сидов:

```bash
rails db:migrate:status
rails db:seed
rails runner 'puts [Author.count, Book.count, Member.count, Borrowing.count].inspect'
```

Проверка ActiveRecord:

```bash
rails console
Author.first.books
Member.first.borrowings
Book.first.available?
Borrowing.first.due_on
```
