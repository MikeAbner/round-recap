class CreateShotOutcomes < ActiveRecord::Migration[8.0]
  def change
    create_table :shot_outcomes do |t|
      t.string :name, null: false
      t.timestamps
    end
  end
end
