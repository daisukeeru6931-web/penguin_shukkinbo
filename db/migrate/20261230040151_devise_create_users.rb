class DeviseCreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.string :encrypted_password, null: false
      t.datetime :remember_created_at
      t.text :introduction
      t.boolean :is_active, null: false, default: true

      t.timestamps
    end
    add_index :users, :email, unique: true
  end
end
