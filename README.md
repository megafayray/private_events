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
7a) Add index function to controller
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

