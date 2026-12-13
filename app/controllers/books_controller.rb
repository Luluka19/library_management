class BooksController < ApplicationController
  before_action :set_book, only: %i[show edit update destroy book_card]
  before_action :require_librarian!, only: %i[new create edit update destroy]

  def index
    @authors = Author.order(:name)
    @books = Book.includes(:author).search(params[:query]).order(:title)
    @books = @books.where(author_id: params[:author_id]) if params[:author_id].present?
    unless params[:available].blank?
      @books = @books.where(available: ActiveModel::Type::Boolean.new.cast(params[:available]))
    end
    @books = @books.page(params[:page]).per(12)

    respond_to do |format|
      format.html
      format.turbo_stream
    end
  end

  def show; end
  def new; @book = Book.new; end
  def edit; end

  def create
    @book = Book.new(book_params)
    if @book.save
      redirect_to @book, notice: "Книга добавлена в каталог."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @book.update(book_params)
      redirect_to @book, notice: "Данные книги обновлены."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @book.destroy
      redirect_to books_path, notice: "Книга удалена."
    else
      redirect_to @book, alert: @book.errors.full_messages.to_sentence
    end
  end

  def book_card
    respond_to do |format|
      format.docx do
        headers["Content-Disposition"] = "attachment; filename=\"book-#{@book.id}-card.docx\""
      end
    end
  end

  private

  def set_book
    @book = Book.find(params[:id])
  end

  def book_params
    params.require(:book).permit(:title, :isbn, :publication_year, :author_id, :cover)
  end
end
