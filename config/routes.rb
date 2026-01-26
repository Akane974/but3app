Rails.application.routes.draw do
  resources :widgets

  # The priority is based upon order of creation: first created -> highest priority.
  # See how all your routes lay out with "rake routes".

  # You can have the root of your site routed with "root"

  root 'welcome#index'
get "/healthz", to: proc { [200, {}, ["OK"]] }
get "/db", to: "db#show"
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
