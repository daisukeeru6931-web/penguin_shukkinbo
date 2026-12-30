class Aquarium < ApplicationRecord
  include ImageValidatable

  has_many :posts, dependent: :restrict_with_error
  has_many :events, dependent: :restrict_with_error
  has_many :exhibits, dependent: :destroy
  has_many :species, through: :exhibits
  has_one_attached :image

  # 都道府県は、住所の先頭から自動で決める（例：愛知県名古屋市港区港楽 → 愛知県）
  before_validation { self.prefecture = address.to_s[/\A(東京都|北海道|京都府|大阪府|.{2,3}県)/] }

  validates_image :image
  validates :name, presence: true, length: { maximum: 30 }
  validates :address, presence: true, length: { maximum: 255 }
  validates :species, presence: true
  validate :address_starts_with_prefecture
  validate :pin_is_placed

  private

  def address_starts_with_prefecture
    errors.add(:address, "は、都道府県から入れてください") if address.present? && prefecture.blank?
  end

  def pin_is_placed
    errors.add(:base, "地図を押して、ピンを立ててください") if latitude.blank? || longitude.blank?
  end
end
