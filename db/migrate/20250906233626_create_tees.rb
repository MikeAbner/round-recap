class CreateTees < ActiveRecord::Migration[8.0]
  def change
    create_table :tees do |t|
      t.references :hole, null: false, foreign_key: true
      t.string :name, null: false
      t.references :tee_type, null: false, foreign_key: true
      t.integer :order, null: false
      t.integer :yardage, null: false
      t.timestamps
    end
  end
end
