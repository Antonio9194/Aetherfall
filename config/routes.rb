Rails.application.routes.draw do
  resources :guilds do
    resources :adventurers
  end

  resources :shops do
    resources :gears
  end

  root "guilds#index"
end
