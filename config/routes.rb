Rails.application.routes.draw do
  # Root route - make the workouts list the homepage
  root "workouts#index"

  # Core resources
  resources :workouts
  resources :meals

  # Health check route
  get "up" => "rails/health#show", as: :rails_health_check
end
