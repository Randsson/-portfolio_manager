Rails.application.routes.draw do
  root "home#index"
  
  # Rotas de autenticação
  get "signup", to: "users#new"
  post "signup", to: "users#create"
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"
  
  # Rotas de usuários
  resources :users, except: [:new, :create] do
    member do
      get :portfolio
    end
  end
  
  # Rotas de projetos
  resources :projects
  
  # Rotas de habilidades (apenas para usuários logados)
  resources :skills, except: [:show]
  
  # Rotas de experiências (apenas para usuários logados)
  resources :experiences, except: [:show]
  
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
