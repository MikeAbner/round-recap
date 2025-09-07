class CreateShotRatings < ActiveRecord::Migration[8.0]
  def change
    create_table :shot_ratings do |t|
      t.timestamps
    end
  end
end
