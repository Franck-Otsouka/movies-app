class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Define the user roles using an enum.
  # The default role is 'user' (integer 0).
  enum role: { user: 0, admin: 1 }
  has_many :movies
  #has_one_attached :avatar
end
