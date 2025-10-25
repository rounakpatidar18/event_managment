class SessionsController < ApplicationController
  include Authentication
  allow_unauthenticated_access only: %i[ new create ]
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_session_url, alert: "Try again later." }

  def new
  end
  
  def create
    # Find user by email
    user = User.find_by(email_address: params[:email_address])
    # Authenticate with password
    if user.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to users_path, notice: "Logged in successfully."
    else
      flash[:alert] = "Invalid email or password."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    terminate_session
    redirect_to new_session_path, notice: "Logged out successfully."
  end
end
