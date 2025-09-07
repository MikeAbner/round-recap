class CreateHoles < ActiveRecord::Migration[8.0]
  def change
    create_table :holes do |t|
      t.references :course, null: false, foreign_key: true
      t.integer :number, null: false
      t.integer :mens_par, null: false
      t.integer :womens_par, null: false
      t.integer :mens_stroke_index, null: false
      t.integer :womens_stroke_index, null: false
      t.timestamps
    end
  end
end
