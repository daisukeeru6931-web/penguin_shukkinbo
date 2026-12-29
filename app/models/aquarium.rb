class Aquarium < ApplicationRecord
  validates :name, presence: true, length: { maximum: 30 }
  validates :prefecture, :address, :latitude, :longitude, presence: true
end