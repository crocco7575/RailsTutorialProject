class Test::SessionsController < ApplicationController
  allow_unauthenticated_access

  def create
    start_new_session_for User.find(params[:user_id])
    redirect_to root_path
  end
end
