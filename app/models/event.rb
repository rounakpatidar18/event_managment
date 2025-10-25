class Event < ApplicationRecord
  belongs_to :user
  has_many :bookings
  has_many :attendees, through: :bookings, source: :user

  validates :end_time, comparison: { greater_than: :start_time, message: "must be after start time" }
  validates :title, :description, :location, :start_time, :end_time, presence: true

end
