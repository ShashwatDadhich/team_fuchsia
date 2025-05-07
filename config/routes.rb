# frozen_string_literal: true

Rails.application.routes.draw do
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get 'up' => 'rails/health#show', as: :rails_health_check

  # Defines the root path route ("/")
  root to: redirect('home')

  get 'home', to: 'watches#home', as: 'home'

  get 'watches', to: 'watches#index', as: 'watches'
  post 'watches', to: 'watches#create'
  get 'watches/new', to: 'watches#new', as: 'new_watch'
  get 'watches/browse', to: 'watches#browse', as: 'browse_watches'
  get 'watches/:id', to: 'watches#show', as: 'watch'
  patch 'watches/:id', to: 'watches#update'
  get 'watches/:id/edit', to: 'watches#edit', as: 'edit_watch'
  delete 'watches/:id', to: 'watches#destroy'

  get 'my_reviews', to: 'reviews#dashboard', as: 'my_reviews'
  get    'watches/:watch_id/reviews/new',     to: 'reviews#new',    as: 'new_watch_review'
  post   'watches/:watch_id/reviews',         to: 'reviews#create', as: 'watch_reviews'
  get    'watches/:watch_id/reviews/:id/edit', to: 'reviews#edit', as: 'edit_watch_review'
  patch  'watches/:watch_id/reviews/:id',     to: 'reviews#update', as: 'watch_review'
  delete 'watches/:watch_id/reviews/:id',     to: 'reviews#destroy'

  get 'favorites', to: 'favorites#index', as: :favorites
  post 'favorites', to: 'favorites#create'
  delete 'favorites/:id', to: 'favorites#destroy', as: :favorite

  # contests
  get 'contests', to: 'contests#index', as: 'contests'
  post 'contests', to: 'contests#create'
  get 'contests/new', to: 'contests#new', as: 'new_contest'
  get 'contests/:id', to: 'contests#show', as: 'contest'
  patch 'contests/:id', to: 'contests#update'
  get 'contests/:id/edit', to: 'contests#edit', as: 'edit_contest'

  # contest submissions
  get 'contests/:id/submissions', to: 'contest_submissions#index', as: 'contest_submissions'
  post 'contests/:id/submissions', to: 'contest_submissions#select_winner', as: 'winning_submission'
  get 'contests/:id/submission', to: 'contest_submissions#show', as: 'contest_submission'
  post 'contests/:id/submission', to: 'contest_submissions#create'
  patch 'contests/:id/submission', to: 'contest_submissions#update'
  get 'contests/:id/new', to: 'contest_submissions#new', as: 'new_contest_submission'
  get 'contests/:id/submission/edit', to: 'contest_submissions#edit', as: 'edit_contest_submission'
  delete 'contests/:id/submission', to: 'contest_submissions#destroy'

  # user cart
  get 'cart', to: 'cart#show', as: 'cart'
  post 'cart/:item_id', to: 'cart#add', as: 'add_to_cart'
  delete 'cart/:item_id', to: 'cart#remove', as: 'remove_from_cart'
  patch 'cart/:item_id', to: 'cart#update', as: 'update_cart'

  # checkout
  get 'checkout-address', to: 'checkout#address', as: 'checkout_address'
  post 'checkout-address', to: 'checkout#set_address'
  get 'checkout-payment/:order_id', to: 'checkout#payment', as: 'checkout_payment'
  post 'checkout-payment/:order_id', to: 'checkout#process_payment'
  get 'order-confirmation/:order_id', to: 'checkout#confirm_order', as: 'order_confirmation'
  post 'order-confirmation/:order_id', to: 'checkout#confirm_order'

  # orders
  get 'orders', to: 'orders#index', as: 'orders'
  get 'orders/:id', to: 'orders#show', as: 'order'

  # profile
  get 'profile', to: 'user_profiles#show', as: 'profile'
  get 'profile/edit', to: 'user_profiles#edit', as: 'edit_profile'
  patch 'profile', to: 'user_profiles#update'
  delete 'profile', to: 'user_profiles#destroy', as: 'delete_profile'

  get 'profile/edit_address/new', to: 'user_profiles#new_address', as: 'new_address'
  get 'profile/edit_address/:address_id', to: 'user_profiles#edit_address', as: 'edit_address'
  patch 'profile/edit_address/:address_id', to: 'user_profiles#update_address', as: 'update_address'
  delete 'profile/edit_address/:address_id', to: 'user_profiles#destroy_address', as: 'destroy_address'
  post 'profile/edit_address', to: 'user_profiles#create_address', as: 'create_address'

  delete 'profile/payment_method/:payment_id', to: 'user_profiles#destroy_payment_method', as: 'destroy_payment_method'

  # user
  get 'users', to: 'users#to_profile', as: 'user_to_profile'
end
