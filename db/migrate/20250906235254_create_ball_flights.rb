class CreateBallFlights < ActiveRecord::Migration[8.0]
  def change
    create_table :ball_flights do |t|
      t.string :name, null: false
      t.timestamps
    end
  end
end
