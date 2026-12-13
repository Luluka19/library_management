Rails.application.routes.draw do
  devise_for :users
  root "home#index"
  get "/home", to: "pages#home", as: :home_page

  get "/about", to: "pages#about", as: :about
  get "/contact", to: "pages#contact", as: :contact

  resources :books do
    get :book_card, on: :member
  end
  resources :authors
  resources :members do
    get :library_card, on: :member
    get :id_scan, on: :member
  end
  resources :borrowings do
    get :mine, on: :collection
    get :borrowings_report, on: :collection
    get :overdue_report, on: :collection
    patch :return, on: :member
  end
end
