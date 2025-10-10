class UserPolicy < ApplicationPolicy
  def set_admin?
    user.has_role?(:admin) # only admins can promote
  end
end
