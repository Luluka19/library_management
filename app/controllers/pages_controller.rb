class PagesController < ApplicationController
  def home
    @current_time = Time.current
    @books_count = Book.count
    @quote = [
      "Чтение — это путешествие, которое всегда можно продолжить.",
      "Книга — маленькая дверь в большой мир.",
      "У каждой книги есть читатель, которому она нужна."
    ].sample
  end

  def about; end
  def contact; end
end
