class Movie < ApplicationRecord
  belongs_to :user
   #  Full-text search
  include PgSearch::Model
  multisearchable against: [:title, :synopsis]

  pg_search_scope :global_search,
  against: [ :title, :synopsis ],
  associated_against: {
    director: [ :first_name, :last_name ]
  },
  using: {
    tsearch: { prefix: true }
  }

  #  Validations
  validates :title, presence: true, uniqueness: true
  validates :release_year, presence: true,
                           numericality: { only_integer: true, greater_than: 1800, less_than_or_equal_to: Date.today.year }
  validates :director, presence: true
  validates :genre, presence: true
  validates :poster_url, presence: true

  # scope
  scope :recent, -> { order(release_year: :desc) }
end
