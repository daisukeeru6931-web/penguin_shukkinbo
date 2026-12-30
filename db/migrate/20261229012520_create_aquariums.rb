class CreateAquariums < ActiveRecord::Migration[8.0]
  def change
    create_table :aquariums do |t|
      t.string :name, null: false
      t.string :prefecture, null: false
      t.string :address, null: false
      t.decimal :latitude, precision: 10, scale: 7, null: false
      t.decimal :longitude, precision: 10, scale: 7, null: false
      t.timestamps
    end
  end
end
