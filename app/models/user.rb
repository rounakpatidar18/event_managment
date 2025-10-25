class User < ApplicationRecord
  has_many :events, dependent: :destroy
  has_many :bookings
  has_many :booked_events, through: :bookings, source: :event
  
  normalizes :email_address, with: ->(e) { e.strip.downcase }
  has_secure_password   # requires bcrypt gem and password_digest column
  validates :email_address, presence: true, uniqueness: true
  validates :password, presence: true, length: { minimum: 6 }, allow_nil: true
end
