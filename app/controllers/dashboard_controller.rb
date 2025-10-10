class DashboardController < ApplicationController
  before_action :authenticate_user! # optional: require login

  def index
    authorize :dashboard, :index?   # Pundit check

    if current_user.admin?
      # Admin dashboard data
      @users = User.all
      @total_users = @users.count
      @total_movies = Movie.count
      @movies = Movie.all
      render "admin/dashboard/index"
    else
      # User dashboard data
      @movies = @movies = policy_scope(Movie)   # Pundit scope decides what they see
      render "users/dashboard/index"
    end
  end
end
