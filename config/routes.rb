Rails.application.routes.draw do
  # 会員のログイン、ログアウト
  devise_for :users, skip: [:registrations], controllers: { sessions: "public/sessions" }

  # 会員の新規登録、ゲストログイン
  devise_scope :user do
    get "users/sign_up" => "public/registrations#new", as: "new_user_registration"
    post "users" => "public/registrations#create", as: "user_registration"
    post "users/guest_sign_in" => "public/sessions#guest_sign_in", as: "guest_sign_in"
  end

  # 会員側
  scope module: :public do
    root to: "homes#top"
    get "about" => "homes#about", as: "about"
    resources :aquariums, only: [:show]
    resources :maps, only: [:index, :show]
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
