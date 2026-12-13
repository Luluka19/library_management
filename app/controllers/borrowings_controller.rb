class BorrowingsController < ApplicationController
  before_action :set_borrowing, only: %i[show edit update destroy return]
  before_action :require_librarian!, only: %i[index new create edit update destroy return borrowings_report overdue_report]
  before_action :authorize_borrowing!, only: %i[show]
  before_action :load_form_collections, only: %i[new edit update]

  def index
    @borrowings = Borrowing.includes(:book, :member).order(borrowed_on: :desc).page(params[:page]).per(20)
  end

  def mine
    return redirect_to new_user_session_path unless current_user
    @borrowings = current_user.member ? current_user.member.borrowings.includes(:book).order(borrowed_on: :desc) : Borrowing.none
    @borrowings = @borrowings.page(params[:page]).per(20)
  end

  def show; end
  def new
    @borrowing = Borrowing.new(borrowed_on: Date.current)
    @books = Book.available.order(:title)
    @members = Member.order(:name)
    @borrowing.build_member if librarian?
  end

  def create
    @borrowing = Borrowing.new(borrowing_params)
    if !librarian?
      @borrowing.member = current_user.member
      unless @borrowing.member
        redirect_to books_path, alert: "Сначала заполните профиль читателя." and return
      end
    end
    if @borrowing.save
      redirect_to (librarian? ? borrowings_path : mine_borrowings_path), notice: "Выдача зарегистрирована."
    else
      @books = Book.available.order(:title)
      @members = Member.order(:name)
      @borrowing.build_member if librarian? && @borrowing.member.nil?
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end
  def update
    if @borrowing.update(borrowing_params)
      redirect_to @borrowing, notice: "Выдача обновлена."
    else
      render :edit, status: :unprocessable_entity
    end
  end
  def destroy
    @borrowing.destroy
    redirect_to borrowings_path, notice: "Запись о выдаче удалена."
  end

  def return
    @borrowing.update!(returned_on: Date.current)
    redirect_to @borrowing, notice: "Книга возвращена."
  end

  def borrowings_report
    @report_borrowings = Borrowing.includes(:member, :book, book: :author).order(:borrowed_on)
    respond_to do |format|
      format.xlsx { response.headers["Content-Disposition"] = 'attachment; filename="borrowings-report.xlsx"' }
    end
  end

  def overdue_report
    @report_borrowings = Borrowing.overdue.includes(:member, :book).order(:due_on)
    respond_to do |format|
      format.xlsx { response.headers["Content-Disposition"] = 'attachment; filename="overdue-report.xlsx"' }
    end
  end

  private
  def load_form_collections
    @books = (librarian? ? Book.all : Book.available).order(:title)
    @members = Member.order(:name)
  end
  def set_borrowing; @borrowing = Borrowing.find(params[:id]); end
  def authorize_borrowing!
    return if librarian? || current_user.member == @borrowing.member
    redirect_to books_path, alert: "Нет доступа к этой выдаче."
  end
  def borrowing_params
    params.require(:borrowing).permit(:book_id, :member_id, :borrowed_on, :due_on, :returned_on,
      member_attributes: %i[id name email phone])
  end
end
