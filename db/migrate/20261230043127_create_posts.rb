class CreatePosts < ActiveRecord::Migration[8.0]
  def change
    create_table :posts do |t|
      t.references :user, null: false, foreign_key: true
      t.references :species, null: false, foreign_key: true
      t.references :aquarium, null: false, foreign_key: true
      t.date :met_on, null: false
      t.text :body

      t.timestamps
    end
  end
end
