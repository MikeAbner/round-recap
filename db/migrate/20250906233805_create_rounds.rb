class CreateRounds < ActiveRecord::Migration[8.0]
  def change
    create_table :rounds do |t|
      t.references :player, null: false, foreign_key: true
      t.references :course, null: false, foreign_key: true
      t.date :played_on, null: false
      t.timestamps
    end
  end
end
