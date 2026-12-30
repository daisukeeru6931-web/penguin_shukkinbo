class CreateExhibits < ActiveRecord::Migration[8.0]
  def change
    create_table :exhibits do |t|
      t.references :species, null: false, foreign_key: true
      t.references :aquarium, null: false, foreign_key: true
      t.timestamps
    end
    add_index :exhibits, [:species_id, :aquarium_id], unique: true
  end
end
