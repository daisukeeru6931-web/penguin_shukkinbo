class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :rememberable, :validatable

  GUEST_EMAIL = "guest@example.com"

  validates :name, presence: true, length: { maximum: 20 }
  validates :introduction, length: { maximum: 200 }

  # ゲストを取り出す（いなければ、1件だけ作る）
  def self.guest
    find_or_create_by!(email: GUEST_EMAIL) do |user|
      user.name = "ゲスト"
      user.password = SecureRandom.hex(10)
    end
  end

  # ゲストかどうか
  def guest?
    email == GUEST_EMAIL
  end

  # 退会した会員は、ログインできないようにする
  def active_for_authentication?
    super && is_active
  end
end
