class CreateMentalFocus < ActiveRecord::Migration[8.0]
  def change
    create_table :mental_focus do |t|
      t.string :name, null: false
      t.timestamps
    end
  end
end
