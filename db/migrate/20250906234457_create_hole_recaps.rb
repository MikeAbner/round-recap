class CreateHoleRecaps < ActiveRecord::Migration[8.0]
  def change
    create_table :hole_recaps do |t|
      t.references :round, null: false, foreign_key: true
      t.references :hole, null: false, foreign_key: true
      t.integer :score
      t.text :notes

      t.timestamps
    end
  end
end
