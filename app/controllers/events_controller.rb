class EventsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]

    def index
      @events = Event.all
      @past_events = Event.past
      @upcoming_events = Event.upcoming
    end

    def new
      @event = Event.new
    end

    def create
      @event = current_user.created_events.build(event_params)
      if @event.save
        #routes to events#index
        redirect_to event_path(@event), notice: "Event created successfully."
        #could do the below to route to the newly created event's page,
        #event_path(@event) → /events/:id → events#show
        # redirect_to event_path(@event), notice: "Event created successfully."
      else
        render :new
      end
    end

    def show
      @event = Event.find(params[:id])
      @users = User.where.not(id: @event.invitees.pluck(:id)) # exclude already invited users
    end

    private

    def event_params
      params.require(:event).permit(:title, :location, :date)
    end
end
