class CreateBagClubs < ActiveRecord::Migration[8.0]
  def change
    create_table :bag_clubs do |t|
      t.references :bag, null: false, foreign_key: true
      t.references :club, null: false, foreign_key: true
      t.timestamps
    end
  end
end
