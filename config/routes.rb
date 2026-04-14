Rails.application.routes.draw do
  devise_for :users
  resources :guilds do
    resources :adventurers
  end

  resources :shops do
    resources :gears
  end

  root "guilds#index"
end
