class CreateShots < ActiveRecord::Migration[8.0]
  def change
    create_table :shots do |t|
      t.references :hole_recaps, null: false, foreign_key: true
      t.integer :shot_number, null: false
      t.references :bag_club, null: false, foreign_key: true
      t.references :swing_type, null: false, foreign_key: true
      t.references :lie_type, null: false, foreign_key: true
      t.references :contact_type, null: false, foreign_key: true
      t.references :launch_direction, null: false, foreign_key: true
      t.references :ball_flight, null: false, foreign_key: true
      t.references :shot_outcome, null: false, foreign_key: true
      t.references :shot_result, null: false, foreign_key: true
      t.references :mental_focus, null: false, foreign_key: true
      t.references :shot_rating, null: false, foreign_key: true
      t.text :notes
      t.timestamps
    end
  end
end
