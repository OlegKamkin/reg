Rails.application.routes.draw do

  root to: 'users#new'

  resource :session, only: %i[new create]
  resources :users, only: %i[new create]
  resources :news, only: %i[new create show destroy]
end
