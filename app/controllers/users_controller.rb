class UsersController < ApplicationController
  def show
    @user = User.find(params[:id])
    @created_events = @user.created_events
    @attended_events = @user.attended_events

    @upcoming_attended_events = @attended_events.where("date > ?", Date.today)
    @past_attended_events = @attended_events.where("date <= ?", Date.today)
  end
end
