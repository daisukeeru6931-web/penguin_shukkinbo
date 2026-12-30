Rails.application.routes.draw do
  # 会員のログイン、ログアウト
  devise_for :users, skip: [:registrations, :confirmations], controllers: { sessions: "public/sessions" }

  # 会員の新規登録、ゲストログイン
  devise_scope :user do
    get "users/sign_up" => "public/registrations#new", as: "new_user_registration"
    post "users" => "public/registrations#create", as: "user_registration"
    post "users/guest_sign_in" => "public/sessions#guest_sign_in", as: "guest_sign_in"
  end

  # 管理者のログイン、ログアウト
  devise_for :admins, path: "admin", controllers: { sessions: "admin/sessions" }

  # 管理者側
  namespace :admin do
    root to: "users#index"
    resources :users, only: [:index, :show] do
      patch :withdraw, on: :member
    end
    resources :comments, only: [:index, :destroy]
    resources :groups, only: [:index, :destroy]
    resources :posts, only: [:index, :destroy]
    resources :species, only: [:index, :create, :edit, :update, :destroy]
    resources :aquariums, only: [:index, :create, :edit, :update, :destroy]
  end

  # 会員側
  scope module: :public do
    root to: "homes#top"
    get "about" => "homes#about", as: "about"
    resources :contacts, only: [:new, :create]
    resources :aquariums, only: [:show]
    resources :maps, only: [:index, :show]
    resources :posts do
      resources :comments, only: [:create, :destroy]
      resource :favorites, only: [:create, :destroy]
    end
    resources :favorites, only: [:index]
    resources :searches, only: [:index]
    resources :groups, except: [:destroy] do
      resource :group_users, only: [:create, :destroy]
      resources :permits, only: [:index, :update, :destroy]
      resources :events, except: [:index] do
        resource :reservations, only: [:create, :destroy]
      end
    end

    # 会員情報の編集、退会、会員ページ
    get "users/confirmation" => "confirmations#show", as: "user_confirmation"
    post "users/confirmation" => "confirmations#create"
    get "users/information/edit" => "users#edit", as: "edit_user_information"
    patch "users/information" => "users#update", as: "user_information"
    get "users/unsubscribe" => "users#unsubscribe", as: "unsubscribe_users"
    patch "users/withdraw" => "users#withdraw", as: "withdraw_users"
    resources :users, only: [:show]
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
