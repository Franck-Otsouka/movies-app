Rails.application.routes.draw do
  get 'dashboard/index'
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  root to: "pages#home"
  get "about", to: "pages#about"
  get "contact", to: "pages#contact"

  resources :movies
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  # Admin dashboard
  namespace :admin do
    get 'dashboard/index'
    get 'dashboard', to: 'dashboard#index', as: :dashboard
  end

  # User dashboard
  get 'dashboard', to: 'dashboard#index', as: :user_dashboard

  # Conditional root for logged-in users
  authenticated :user do
    root to: 'dashboard#index', as: :authenticated_root
  end

  resources :users do
    member do
      patch :set_admin
    end
  end

  # Root for non-authenticated users
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
