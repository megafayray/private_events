class Event < ApplicationRecord
  belongs_to :creator, class_name: 'User', foreign_key: :creator_id
  has_many :attendances
  has_many :attendees, through: :attendances, source: :attendee

  has_many :invitations
  has_many :invitees, through: :invitations, source: :invitee
  
  scope :past, -> { where("date < ?", Date.today) }
  scope :upcoming, -> { where("date >= ?", Date.today) }

  scope :public_events, -> { where(private: false) }
  scope :private_events, -> { where(private: true) }
end
