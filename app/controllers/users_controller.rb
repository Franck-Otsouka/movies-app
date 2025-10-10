class UsersController < ApplicationController
  def set_admin
    user = User.find(params[:id])
    authorize user, :set_admin?, policy_class: UserPolicy # Assuming a UserPolicy
    user.add_role :admin
    redirect_to users_path, notice: "#{user.email} is now an admin."
  end
  def index
    authorize User # ensure policy applies
    @users = User.all
  end
end
