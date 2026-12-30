class Species < ApplicationRecord
  has_many :posts, dependent: :restrict_with_error
  has_many :exhibits, dependent: :restrict_with_error
  has_many :aquariums, through: :exhibits

  validates :name, presence: true, uniqueness: true, length: { maximum: 30 }
end
