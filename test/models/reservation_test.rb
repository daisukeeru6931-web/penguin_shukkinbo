require "test_helper"

class ReservationTest < ActiveSupport::TestCase
  setup do
    @event = events(:first_event)
    @reservation = Reservation.new(event: @event, user: users(:sato))
  end

  test "会のメンバーは予約できる" do
    assert @reservation.save
  end

  test "メンバーでない人は予約できない" do
    assert_not Reservation.new(event: @event, user: users(:suzuki)).save
  end

  test "定員になったら予約できない" do
    @reservation.save!
    GroupUser.create!(group: groups(:penta), user: users(:suzuki), status: :approved)
    assert_not Reservation.new(event: @event.reload, user: users(:suzuki)).save
  end

  test "日時を過ぎたら予約できない" do
    @event.update_column(:started_at, 1.day.ago)
    assert_not @reservation.save
  end

  test "会から抜けると、予約も消える" do
    member = GroupUser.create!(group: groups(:penta), user: users(:suzuki), status: :approved)
    Reservation.create!(event: @event.reload, user: users(:suzuki))
    assert_difference("Reservation.count", -1) { member.destroy }
  end
end
