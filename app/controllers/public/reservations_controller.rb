class Public::ReservationsController < ApplicationController
  before_action :authenticate_user!
  before_action :reject_non_member
  before_action :set_event

  # 予約する（同時に押されても定員を超えないように、1人ずつ順番に処理する）
  def create
    reservation = Reservation.new(event: @event, user: current_user)
    if @event.with_lock { reservation.save }
      redirect_to group_event_path(@group, @event), notice: "予約しました", status: :see_other
    else
      redirect_to group_event_path(@group, @event), alert: reservation.errors.full_messages.first, status: :see_other
    end
  end

  # 予約を取り消す（日時を過ぎたら、取り消せない）
  def destroy
    if @event.finished?
      return redirect_to group_event_path(@group, @event), alert: "日時を過ぎた予約は、取り消せません", status: :see_other
    end

    current_user.reservations.where(event: @event).destroy_all
    redirect_to group_event_path(@group, @event), notice: "予約を取り消しました", status: :see_other
  end

  private

  def set_event
    @group = Group.find(params[:group_id])
    @event = @group.events.find(params[:event_id])
  end
end
