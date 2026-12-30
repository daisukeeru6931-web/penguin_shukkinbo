Rails.application.routes.draw do
  devise_for :users
  # 会員側
  scope module: :public do
    root to: "homes#top"
    get "about" => "homes#about", as: "about"
    resources :aquariums, only: [:show]
    resources :maps, only: [:index, :show]
  end

  get "up" => "rails/health#show", as: :rails_health_check
end