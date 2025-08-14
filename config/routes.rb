Rails.application.routes.draw do
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)

  resources :municipios do
    resources :barrios, only: [:index, :new, :create] 
    resources :lideres, only: [:index, :new, :create] 
  end

  resources :barrios, except: [:index, :new, :create] do
    resources :puestos_votacion, only: [:index, :new, :create]
    resources :personas_votantes, only: [:index, :new, :create]
  end

  resources :puestos_votacion, except: [:index, :new, :create] do
    resources :personas_votantes, only: [:index, :new, :create]
  end

  resources :lideres, except: [:index, :new, :create] do
    resources :personas_votantes, only: [:index, :new, :create] 
  end

  resources :personas_votantes, only:[:index]

  # Página raíz (puedes cambiarla luego)
  root to: "personas_votantes#index"
end
