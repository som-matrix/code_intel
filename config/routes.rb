CodeIntel::Engine.routes.draw do
  resources :chats, only: [ :index, :show, :new, :create ] do
    resources :messages, only: [ :create ]
  end
end
