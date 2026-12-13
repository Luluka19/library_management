class AuthorsController < ApplicationController
  before_action :set_author, only: %i[show edit update destroy]
  before_action :require_librarian!, only: %i[new create edit update destroy]

  def index
    @authors = Author.includes(:books).order(:name).page(params[:page]).per(12)
  end
  def show; end
  def new; @author = Author.new; @author.books.build; end
  def edit; @author.books.build; end

  def create
    @author = Author.new(author_params)
    if @author.save
      redirect_to @author, notice: "Автор добавлен."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @author.update(author_params)
      redirect_to @author, notice: "Данные автора обновлены."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @author.destroy
      redirect_to authors_path, notice: "Автор удалён."
    else
      redirect_to @author, alert: @author.errors.full_messages.to_sentence
    end
  end

  private
  def set_author; @author = Author.find(params[:id]); end
  def author_params
    params.require(:author).permit(:name, :biography,
      books_attributes: %i[id title isbn publication_year _destroy])
  end
end
