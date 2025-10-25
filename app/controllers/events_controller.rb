class EventsController < ApplicationController
  before_action :set_user , only: [:new, :create, :show, :index]
  before_action :set_event, only: [:show]

  def index
    @events = Event.all
  end

  def new
    @event = @user.events.new
  end

  def create
    @event = @user.events.build(event_params)
    if @event.save
      redirect_to user_events_path(@user)
    else
      render :new
    end
  end

  def show
    # @event is already set
    @booking = @event.bookings.find_by(user_id: current_user) if current_user
  end


  private

  def set_user
    if params[:user_id].present?
      @user = User.find(params[:user_id])
    end
  end

  def set_event
    @event = Event.find(params[:id])
  end

  def event_params
    params.require(:event).permit(:title, :description, :location, :start_time, :end_time)
  end
end
