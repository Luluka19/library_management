class MembersController < ApplicationController
  before_action :set_member, only: %i[show edit update destroy library_card id_scan]
  before_action :require_librarian!, only: %i[index new create edit destroy]
  before_action :authorize_member!, only: %i[show update library_card id_scan]

  def index; @members = Member.order(:name).page(params[:page]).per(20); end
  def show; end
  def new; @member = Member.new; end
  def edit; end

  def create
    @member = Member.new(member_params)
    if @member.save
      redirect_to @member, notice: "Читатель добавлен."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @member.update(member_params)
      redirect_to @member, notice: "Профиль обновлён."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @member.destroy
      redirect_to members_path, notice: "Читатель удалён."
    else
      redirect_to @member, alert: @member.errors.full_messages.to_sentence
    end
  end

  def library_card
    respond_to do |format|
      format.docx do
        headers["Content-Disposition"] = "attachment; filename=\"library-card-#{@member.id}.docx\""
      end
    end
  end

  def id_scan
    return head :not_found unless @member.id_scan.attached?
    send_data @member.id_scan.download, filename: @member.id_scan.filename.to_s,
      type: @member.id_scan.content_type, disposition: "attachment"
  end

  private
  def set_member; @member = Member.find(params[:id]); end
  def authorize_member!
    return if librarian? || current_user.member == @member
    redirect_to books_path, alert: "Нет доступа к профилю этого читателя."
  end
  def member_params; params.require(:member).permit(:name, :email, :phone, :id_scan); end
end
