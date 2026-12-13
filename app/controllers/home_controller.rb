class HomeController < ApplicationController
  def index
    @current_time = Time.current
    @books_count = Book.count
    @quote = [
      "Чтение — это путешествие, которое всегда можно продолжить.",
      "Книга — маленькая дверь в большой мир.",
      "У каждой книги есть читатель, которому она нужна."
    ].sample
    render "pages/home"
  end
end
