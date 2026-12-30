# 観察会（会の中で行う集まり）
class Event < ApplicationRecord
  belongs_to :group
  belongs_to :aquarium
  has_many :reservations, dependent: :destroy

  validates :name, presence: true, length: { maximum: 30 }
  validates :started_at, :capacity, presence: true
  validates :capacity, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 9999 }, allow_nil: true
  validates :introduction, length: { maximum: 500 }
  validate :started_at_is_not_past
  validate :capacity_is_enough, on: :update

  # 日時を過ぎたか
  def finished?
    started_at <= Time.current
  end

  # 定員になったか
  def full?
    reservations.count >= capacity
  end

  # この会員が予約しているか
  def reserved_by?(user)
    reservations.exists?(user_id: user.id)
  end

  # 予約した人（予約した順）
  def reserved_users
    User.joins(:reservations).merge(reservations).order("reservations.id")
  end

  private

  def started_at_is_not_past
    errors.add(:started_at, "に、過去の日時は選べません") if started_at.present? && finished?
  end

  # 定員は、予約した人数より少なくできない
  def capacity_is_enough
    errors.add(:capacity, "は、予約した人数（#{reservations.count}人）以上にしてください") if capacity.present? && capacity < reservations.count
  end
end
