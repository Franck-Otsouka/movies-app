class MoviePolicy < ApplicationPolicy
  # NOTE: Up to Pundit v2.3.1, the inheritance was declared as
  # `Scope < Scope` rather than `Scope < ApplicationPolicy::Scope`.
  # In most cases the behavior will be identical, but if updating existing
  # code, beware of possible changes to the ancestors:
  # https://gist.github.com/Burgestrand/4b4bc22f31c8a95c425fc0e30d7ef1f5
  class Scope < ApplicationPolicy::Scope
    # NOTE: Be explicit about which records you allow access to!
    def resolve
      if user.admin?
        scope.all
      else
        # If you only want movies created by the user:
        # scope.where(user: user)

        # If you want all users to see *all movies* (read-only):
        scope.all
      end
    end
  end

  def index?
    true
  end

  def show?
    true
  end

  def create?
    user.role == "admin" || record.user == user # Only admins can create a movie
  end

  def update?
    user.role == "admin" || record.user == user # Admin or owner
    # record: the movie passed to the `authorize` method in controller
    # user: the `current_user` signed in with Devise
  end

  def destroy?
    user.role == "admin" || record.user == user # Only admins can destroy a movie
  end

  def edit?
    user.role == "admin" || record.user == user # Admin or owner
  end
end
