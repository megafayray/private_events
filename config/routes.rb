Rails.application.routes.draw do
  devise_for :users

  get "up" => "rails/health#show", as: :rails_health_check

  root "events#index"

  resources :users, only: [ :show ] # GET /users/:id
  resources :events do # GET events#index, events#new, events#show, POST events#create
    # below are nested resources, so they are called with "event_#{attend/leave/invite/multiple}_path"
    post "attend", to: "attendances#create", as: :attend # POST /events/:event_id/attend aka event_attend_path
    delete "leave", to: "attendances#destroy", as: :leave # DELETE /events/:event_id/leave aka event_leave_path
    post "invite_multiple", to: "invitations#invite_multiple" # POST invite_multiple_event_path(@event) aka event_invite_multiple_path
    # resources :attendances, only: [:create, :destroy]
    resources :invitations, only: [ :create ] # POST /events/:event_id/invitations => invitations#create
  end
end
