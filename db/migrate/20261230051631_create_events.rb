class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.references :group, null: false, foreign_key: true
      t.references :aquarium, null: false, foreign_key: true
      t.string :name, null: false
      t.datetime :started_at, null: false
      t.integer :capacity, null: false
      t.text :introduction

      t.timestamps
    end
  end
end
