class CreateTeeRatings < ActiveRecord::Migration[8.0]
  def change
    create_table :tee_ratings do |t|
      t.references :course, null: false, foreign_key: true
      t.string :name, null: false
      t.integer :order, null: false
      t.string :gender, null: false
      t.integer :slope, null: false
      t.decimal :rating, null: false
      t.timestamps
    end
  end
end
