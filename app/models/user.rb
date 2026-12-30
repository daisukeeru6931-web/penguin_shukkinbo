class User < ApplicationRecord
  include ImageValidatable

  devise :database_authenticatable, :registerable, :rememberable, :validatable, :confirmable

  GUEST_EMAIL = "guest@example.com"

  has_many :posts, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :favorites, dependent: :destroy
  has_many :groups, dependent: :destroy
  has_many :group_users, dependent: :destroy
  has_many :reservations, dependent: :destroy
  has_one_attached :profile_image

  validates :name, presence: true, length: { maximum: 20 }
  validates :introduction, length: { maximum: 200 }
  validates_image :profile_image

  # ゲストを取り出す（いなければ、1件だけ作る）
  def self.guest
    find_or_create_by!(email: GUEST_EMAIL) do |user|
      user.name = "ゲスト"
      user.password = SecureRandom.hex(10)
      user.skip_confirmation!
    end
  end

  # 名前にキーワードが入っている会員（退会した会員とゲストは出さない）
  def self.search_for(word)
    where(is_active: true).where.not(email: GUEST_EMAIL).where("name LIKE ? ESCAPE '!'", like_word(word))
  end

  # ゲストかどうか
  def guest?
    email == GUEST_EMAIL
  end

  # 退会した会員は、ログインできないようにする
  def active_for_authentication?
    super && is_active
  end

  # 退会する（会員は「退会」の状態で残し、記録などは消す）
  def withdraw
    transaction do
      posts.destroy_all
      comments.destroy_all
      favorites.destroy_all
      groups.destroy_all
      group_users.destroy_all
      reservations.destroy_all
      update!(is_active: false)
    end
  end
end
