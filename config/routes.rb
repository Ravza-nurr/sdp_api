Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :users
      resources :scales
      resources :surveys
      resources :responses
      resources :analysis_reports
    end
  end
end
