class InvitationsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_event
  before_action :authorize_creator!

  def create
    invite_user(params[:invitee_id])
    redirect_to event_path(@event)
  end

  def invite_multiple
    user_ids = params[:user_ids] || []
    invited = []
    already_invited = []

    user_ids.each do |user_id|
      result = invite_user(user_id)
      if result == :invited
        invited << User.find(user_id).email
      elsif result == :already_invited
        already_invited << User.find(user_id).email
      end
    end

    flash[:notice] = "Invited: #{invited.join(', ')}" if invited.any?
    flash[:alert]  = "Already invited: #{already_invited.join(', ')}" if already_invited.any?
    redirect_to event_path(@event)
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def authorize_creator!
    unless @event.creator == current_user
      redirect_to event_path(@event), alert: "You're not authorized to invite users to this event."
    end
  end

  def invite_user(user_id)
    user = User.find_by(id: user_id)
    return :not_found if user.nil?
    return :already_invited if @event.invitees.include?(user)

    @event.invitations.create(invitee: user)
    :invited
  end
end
