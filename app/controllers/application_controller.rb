class ApplicationController < ActionController::Base
  before_action :authenticate_user!, unless: :public_page?

  helper_method :librarian?

  private

  def public_page?
    devise_controller? || (controller_name == "home" && action_name == "index") ||
      (controller_name == "pages" && action_name.in?(%w[home about contact])) ||
      (controller_name == "books" && action_name.in?(%w[index show]))
  end

  def librarian?
    current_user&.librarian?
  end

  def require_librarian!
    return if librarian?
    redirect_to books_path, alert: "Действие доступно только библиотекарю."
  end
end
