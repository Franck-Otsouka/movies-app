class CreateMovies < ActiveRecord::Migration[7.1]
  def change
    create_table :movies do |t|
      t.string :title
      t.string :genre
      t.date :release_date
      t.string :director
      t.text :description
      t.float :rating

      t.timestamps
    end
  end
end
