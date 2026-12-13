module ApplicationHelper
  def book_availability(book)
    book.available? ? "Доступна" : "Выдана"
  end

  def availability_badge(book)
    css = book.available? ? "bg-success" : "bg-secondary"
    content_tag(:span, book_availability(book), class: "badge #{css}")
  end
end
