# README

Odin Project: Private Events

https://www.theodinproject.com/lessons/ruby-on-rails-private-events

Create rails app and set up GitHub
1) rails new private_events
2) cd private_events
3) To avoid GitHub actions running tests prematurely and sending run fail emails:
    a) cd .github/workflows
    b) code ci.yml and comment out lines related to testing
4) Create GitHub repo
5) git add .
6) git commit -m "Initial commit"
7) git remote add origin <SSH code>
8) git push -u origin main

Create models and controllers
1) bin/rails generate model Event location:string date:date
2) bin/rails db:migrate (run this any time you generate a migration, whether a new one or you make changes to an existing table)
3) cd app/models code event.rb
4) Add assocations to model file
5) code config/routes.rb
6) Add "resources :events" to set up crud routes
7) bin/rails generate controller Events
    a) Add index function to controller
8) touch app/views/events/index.html.erb

Set up Devise
1) bundle add devise
2) rails generate devise:install
3) code config/routes.rb and set root path to Events page like so root "events#index"
4) code config/environments/development.rb and confirm that the following line is present: config.action_mailer.default_url_options = { host: 'localhost', port: 3000 }
5) rails generate devise User
6) rails db:migrate

Add associations
1) code app/models/event.rb add belongs_to :creator, class_name: 'User', foreign_key: 'creator_id'
2) code app/models/user.rb add has_many :created_events, class_name: 'Event', foreign_key: 'creator_id'
3) bin/rails generate migration AddCreatorIdToEvents creator_id:integer
4) bin/rails db:migrate


1) bin/rails generate controller Users
2) code app/controllers/users_controller.rb and add a show action
3) touch app/views/users/show.html.erb
4) code config/routes.rb and add resources :users, only: [:show]

Make changes to tables
0) Code db/schema.rb to see existing columns within tables
1) bin/rails generate migration AddTitleToEvents title:string
2) bin/rails db:migrate

Add name to Users
1) bin/rails generate migration AddNameToUsers name:string
2) bin/rails db:migrate

Update Devise form to include names
1) rails generate devise:views users
2) Update application_controller.rb to include:
    before_action :configure_permitted_parameters, if: :devise_controller?

    protected

    def configure_permitted_parameters
        # Allow name on sign up and account update
        devise_parameter_sanitizer.permit(:sign_up, keys: [:name])
        devise_parameter_sanitizer.permit(:account_update, keys: [:name])
    end
3) Add the name field to app/views/devise/registrations/new.html.erb (and edit.html.erb):
    <div class="field">
        <%= f.label :name %><br />
        <%= f.text_field :name, autofocus: true, autocomplete: "name" %>
    </div>

Resources and their routes/paths
0) resources :controllernameplural -> CRUD, creates all default paths
1) controllernameplural_path -> returns URL /controllernameplural (index)
2) controllernamesingular_path(:id) -> returns URL /controllernamesingular/:id (show)
3) new_controllernamesingular_path -> returns URL /controllernamesingular/new (new)

Nested resources and their routes/paths
1)  Nested resources, so they are called with "event_#{attend/leave/invite_multiple}_path"
    resources :events do
    post "attend", to: "attendances#create", as: :attend #POST /events/:event_id/attend aka event_attend_path
    delete "leave", to: "attendances#destroy", as: :leave #DELETE /events/:event_id/leave aka event_leave_path
    post 'invite_multiple', to: 'invitations#invite_multiple' #POST invite_multiple_event_path(@event) aka event_invite_multiple_path
    #resources :attendances, only: [:create, :destroy]
    resources :invitations, only: [:create] #POST /events/:event_id/invitations => invitations#create
  end

Devise sign out bug
1) In app/views/layouts/application.rb 
2) The following line sends URL /user/sign_out and throws an error
    <%= link_to "LOG OUT", destroy_user_session_path, method: :delete %>
3) Instead use
    <%= button_to "LOG OUT", destroy_user_session_path, method: :delete %>

Displaying flash messages
1) In app/views/layouts/application.rb 
2) <% flash.each do |key, value| %>
      <p class="flash <%= key %>"><%= value %></p>
    <% end %>

Rubocop linting
1) bundle install
    Installs the gems linked to in Gemfile and locks versions
2) bundle exec rubocop
    Runs rubocop linting using the correct versions specific to the project
3) bundle exec rubocop -a
    Safely autocorrects, so corrections won't change the semantics of the code and will be fully equivalent to what you had written