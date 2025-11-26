Rails.application.routes.draw do
  get "static/home"
  root to: "static#home" 
  resources :todos
  # get "/projects", to: "projects#index"
  # get "/projects/new", to: "projects#new", as: "new_project"
  # get "/projects/:id", to: "projects#show", as: "project"
  # get "/projects/:id/edit", to: "projects#edit", as: "edit_project"
  # post "/projects", to: "projects#create"
  # patch "/projects/:id", to: "projects#update"
  # delete "/projects/:id", to: "projects#destroy"

  #instead of the above 7, just use:
  resources :projects

  get "up" => "rails/health#show", as: :rails_health_check
end