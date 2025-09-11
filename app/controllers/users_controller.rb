class UsersController < ApplicationController
  def show
    @user = User.find(params[:id])
    @created_events = @user.created_events
    @attended_events = @user.attended_events
    @invited_events = @user.invited_events

    @outstanding_invites = @user.invited_events.select do |event|
      !event.attendees.include?(@user) && event.date.future?
    end
    
    @upcoming_attended_events = @attended_events.where("date > ?", Date.today)
    @past_attended_events = @attended_events.where("date <= ?", Date.today)
  end
end
