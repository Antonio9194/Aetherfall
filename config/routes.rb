Rails.application.routes.draw do
  get "adventurers/index"
  get "adventurers/show"
  get "adventurers/new"
  get "adventurers/edit"
  resources :guilds do
    resources :adventurers
  end
  root "guilds#index"
end
