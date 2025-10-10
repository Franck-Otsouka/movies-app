class AddSynopsisToMovies < ActiveRecord::Migration[7.1]
  def change
    add_column :movies, :synopsis, :text
  end
end
