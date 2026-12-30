# 推しペンギンの会（user は、会を作った会員）
class Group < ApplicationRecord
  include ImageValidatable

  belongs_to :user
  has_many :group_users, dependent: :destroy
  has_many :events, dependent: :destroy
  has_one_attached :image

  validates :name, presence: true, length: { maximum: 30 }
  validates :introduction, :rule, length: { maximum: 500 }
  validates_image :image

  # 会を作った人は、自動でメンバーになる
  after_create { group_users.create!(user: user, status: :approved) }

  # 会のメンバー（承認された人だけ。入った順）
  def members
    User.joins(:group_users).merge(group_users.approved).order("group_users.id")
  end

  # メンバーの人数
  def members_count
    group_users.count(&:approved?)
  end

  # この会員の参加の状態（申請中なら applying、メンバーなら approved、どちらでもなければ nil）
  def status_of(user)
    group_users.find { |group_user| group_user.user_id == user.id }&.status
  end
end
