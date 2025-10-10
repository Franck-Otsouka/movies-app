class Admin::BaseController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin

  private

  def authorize_admin
    unless current_user.admin?
      flash[:alert] = "You are not authorized to view the admin dashboard."
      redirect_to root_path
    end
  end
end
