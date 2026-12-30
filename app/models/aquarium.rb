class Aquarium < ApplicationRecord
  include ImageValidatable

  has_many :posts, dependent: :restrict_with_error
  has_many :events, dependent: :restrict_with_error
  has_many :exhibits, dependent: :destroy
  has_many :species, through: :exhibits
  has_one_attached :image

  validates_image :image
  validates :name, presence: true, length: { maximum: 30 }
  validates :prefecture, :address, :latitude, :longitude, presence: true
  validates :species, presence: true
end
