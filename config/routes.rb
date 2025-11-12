Rails.application.routes.draw do
  root "root#index"

  get "auth/github/callback", to: "sessions#create"
  resource :sessions, only: [:destroy]
end
