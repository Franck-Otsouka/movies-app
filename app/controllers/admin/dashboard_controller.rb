class Admin::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin

  def index
    # Logic for admin dashboard
    @users = User.all
    @total_users = @users.count
    @total_movies = Movie.count
    @movies = Movie.all
  end

  private

  def require_admin
    redirect_to root_path, alert: "Access denied" unless current_user.admin?
  end
end
