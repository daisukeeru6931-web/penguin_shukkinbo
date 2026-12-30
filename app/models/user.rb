class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :rememberable, :validatable

  validates :name, presence: true, length: { maximum: 20 }
  validates :introduction, length: { maximum: 200 }

  # 退会した会員は、ログインできないようにする
  def active_for_authentication?
    super && is_active
  end
end
