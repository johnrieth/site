# config/routes.rb
Rails.application.routes.draw do
  root "home#index"

  resources :posts,    only: [ :index, :show ], path: "blog"
  resources :projects, only: [ :index ]

  namespace :admin do
    root to: "posts#index"
    resources :posts
    resources :projects
  end

  # Rails 8 auth routes (generated)
  resource  :session
  resources :passwords, param: :token
end
