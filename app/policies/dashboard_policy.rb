class DashboardPolicy < ApplicationPolicy
  def index?
    user.present? # Any logged-in user can view *some* dashboard
  end
end
