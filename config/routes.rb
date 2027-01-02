Rails.application.routes.draw do
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check

  # Corporate website routes
  root "pages#home"
  get "about-us" => "pages#about", as: :about
  get "infrastructure" => "pages#infrastructure", as: :infrastructure
  get "quality" => "pages#quality", as: :quality
  get "contact-us" => "pages#contact", as: :contact

  # Product catalog routes
  get "products" => "products#index", as: :products
  get "products/:slug" => "products#show", as: :product

  # Inquiry form routes
  get "inquiry" => "inquiries#new", as: :inquiry
  post "inquiry" => "inquiries#create"

  # Admin panel routes (protected by HTTP Basic Auth)
  namespace :admin do
    root "inquiries#index"
    resources :inquiries, only: %i[index show destroy]
  end

  # SEO sitemap
  get "sitemap.xml" => "pages#sitemap", as: :sitemap, defaults: { format: :xml }
end
