puts "Очистка и заполнение учебной библиотеки..."
Borrowing.delete_all
Book.delete_all
Member.delete_all
Author.delete_all

authors = [
  Author.create!(name: "Александр Пушкин", biography: "Русский поэт и прозаик. Автор классических произведений русской литературы."),
  Author.create!(name: "Фёдор Достоевский", biography: "Русский писатель, исследовавший сложные нравственные и психологические темы."),
  Author.create!(name: "Антон Чехов", biography: "Русский писатель и драматург, мастер короткого рассказа.")
]

books = [
  Book.create!(title: "Капитанская дочка", isbn: "978-5-17-000001-1", publication_year: 1836, author: authors[0]),
  Book.create!(title: "Евгений Онегин", isbn: "978-5-17-000002-8", publication_year: 1833, author: authors[0]),
  Book.create!(title: "Преступление и наказание", isbn: "978-5-17-000003-5", publication_year: 1866, author: authors[1]),
  Book.create!(title: "Идиот", isbn: "978-5-17-000004-2", publication_year: 1869, author: authors[1]),
  Book.create!(title: "Вишнёвый сад", isbn: "978-5-17-000005-9", publication_year: 1904, author: authors[2])
]

librarian = User.find_or_create_by!(email: "librarian@example.test") do |user|
  user.password = "Library123!"
  user.password_confirmation = "Library123!"
  user.role = "librarian"
end
reader_user = User.find_or_create_by!(email: "reader@example.test") do |user|
  user.password = "Library123!"
  user.password_confirmation = "Library123!"
  user.role = "reader"
end

members = []
members << (reader_user.member || Member.create!(name: "Мария Иванова", email: "reader@example.test", user: reader_user))
[ ["Анна Смирнова", "reader1@example.test", "+7-900-000-001"],
  ["Иван Петров", "reader2@example.test", "+7-900-000-002"],
  ["Олег Соколов", "reader3@example.test", "+7-900-000-003"] ].each do |name, email, phone|
  members << Member.create!(name: name, email: email, phone: phone)
end

Borrowing.create!(book: books[0], member: members[0], borrowed_on: 5.days.ago.to_date)
Borrowing.create!(book: books[2], member: members[1], borrowed_on: 20.days.ago.to_date)


puts "Готово: #{Author.count} автора, #{Book.count} книг, #{Member.count} читателя, #{Borrowing.count} выдачи."
