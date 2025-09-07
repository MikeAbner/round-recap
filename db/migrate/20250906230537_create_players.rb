class CreatePlayers < ActiveRecord::Migration[8.0]
  def change
    create_table :players do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.string :password_digest, null: false
      t.boolean :confirmed, default: false
      t.string :confirmation_token
      t.datetime :last_login_at
      t.timestamps
    end

    add_index :players, :email, unique: true
  end
end
