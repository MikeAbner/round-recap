class CreateLaunchDirections < ActiveRecord::Migration[8.0]
  def change
    create_table :launch_directions do |t|
      t.string :name, null: false
      t.timestamps
    end
  end
end
