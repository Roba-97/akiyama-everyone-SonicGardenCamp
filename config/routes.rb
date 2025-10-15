Rails.application.routes.draw do
  root "posts#index"
  devise_for :users
  get "users/:id", to: 'users#show', as: "user", constraints: { id: /\d+/ }
  resources :akiyamas, only: [ :new, :create, :show ] do
    resources :posts, only: [ :show, :new, :create ], module: :akiyamas do
      member do
        post "comment"
        post "like"
      end
    end
  end
  resources :posts, only: :index

  # デプロイのときに必須（消さないで）
  get "up" => "rails/health#show", as: :rails_health_check
end
