class EventsController < ApplicationController
  before_action :authenticate_user!, only: [ :new, :create ]

    def index
      # @events = Event.all

      if current_user
        # Show public events + private events created by user or invited to user
        @events = Event.public_events.or(
          Event.where(private: true)
               .where("creator_id = ? OR id IN (?)", current_user.id, current_user.invited_events.select(:id))
        )
      else
        # Only show public events to non-logged-in users
        @events = Event.public_events
      end

      @past_events = Event.past
      @upcoming_events = Event.upcoming
    end

    def new
      @event = Event.new
    end

    def create
      @event = current_user.created_events.build(event_params)
      if @event.save
        # routes to events#index
        redirect_to event_path(@event), notice: "Event created successfully."
        # could do the below to route to the newly created event's page,
        # event_path(@event) → /events/:id → events#show
        # redirect_to event_path(@event), notice: "Event created successfully."
      else
        render :new
      end
    end

    def show
      @event = Event.find(params[:id])
      @users = User.where.not(id: @event.invitees.pluck(:id)) # exclude already invited users
    end

    def update
      @event = Event.find(params[:id])

      # Ensure only the creator can update the event
      if @event.creator == current_user
        if @event.update(event_params)
          redirect_to @event, notice: "Event updated successfully."
        else
          render :edit, alert: "Failed to update event."
        end
      else
        redirect_to events_path, alert: "You are not authorized to edit this event."
      end
    end

    private

    def event_params
      params.require(:event).permit(:title, :location, :date, :private)
    end
end
