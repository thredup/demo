Rails.application.routes.draw do
  root "pages#index"
  resources :orders, only: [:index]
  resources :returns, only: [:index, :new]

  get "up" => "rails/health#show", as: :rails_health_check

  mount API => "/"
end
