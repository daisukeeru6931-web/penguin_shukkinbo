class Species < ApplicationRecord
  include ImageValidatable

  has_many :posts, dependent: :restrict_with_error
  has_many :exhibits, dependent: :restrict_with_error
  has_many :aquariums, through: :exhibits
  has_one_attached :image

  validates_image :image
  validates :name, presence: true, uniqueness: true, length: { maximum: 30 }
end
