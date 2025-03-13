Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'
  post "login", to: "authentication#login"
  devise_for :users
  namespace :api do 
    namespace :v1 do
      resources :books
      resources :authors
    end
  end
end
