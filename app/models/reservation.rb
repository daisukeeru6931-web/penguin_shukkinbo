# 観察会の予約
class Reservation < ApplicationRecord
  belongs_to :event
  belongs_to :user

  # 同じ観察会を、重ねて予約できない
  validates :user_id, uniqueness: { scope: :event_id }
  validate :can_reserve, on: :create

  private

  # 予約できるのは、会のメンバーだけ。日時を過ぎたときと、定員になったときは予約できない
  def can_reserve
    return if event.nil? || user.nil?

    errors.add(:base, "予約できるのは、会のメンバーだけです") unless event.group.status_of(user) == "approved"
    errors.add(:base, "日時を過ぎた観察会は、予約できません") if event.finished?
    errors.add(:base, "定員になったため、予約できません") if event.full?
  end
end
