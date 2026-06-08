Rails.application.routes.draw do
  resource :session
  resource :registration, only: [:new, :create]

  resources :articles do
    member do
      patch :report
    end
  end

  root "articles#index"
end