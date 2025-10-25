class BookingsController < ApplicationController
  before_action :set_event

  def create
    @booking = @event.bookings.build(user: current_user) 

    if @booking.save
      redirect_to event_path(@event), notice: "You have successfully booked this event!"
    else
      redirect_to event_path(@event), alert: "You already booked this event or something went wrong."
    end
  end

  def destroy
    @booking = @event.bookings.find(params[:id])
    @booking.destroy
    redirect_to event_path(@event), notice: "Booking cancelled."
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end
end
