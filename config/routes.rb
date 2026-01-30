Rails.application.routes.draw do
  get "feature_overrides/create"
  get "feature_overrides/destroy"
  get "feature_flags/index"
  get "feature_flags/new"
  get "feature_flags/create"
  get "feature_flags/edit"
  get "feature_flags/update"
  get "feature_flags/show"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  # get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"

  # config/routes.rb

  root "feature_flags#index"

  resources :feature_flags do
    resources :feature_overrides, only: [:create, :destroy]
  end

end
