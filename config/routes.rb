Rails.application.routes.draw do
  get "shops/index"
  get "shops/show"
  get "shops/new"
  get "shops/edit"
  resources :guilds do
    resources :adventurers
  end

  resources :shops do
    resources :gears
  end

  root "guilds#index"
end
