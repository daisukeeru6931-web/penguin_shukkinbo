class Public::GroupUsersController < ApplicationController
  before_action :authenticate_user!
  before_action :reject_non_member
  before_action :set_group

  # 参加を申請する（会を作った人が承認するまで「申請中」）
  def create
    current_user.group_users.find_or_create_by!(group: @group)
    redirect_to group_path(@group), notice: "参加を申請しました", status: :see_other
  end

  # 申請を取り消す、会から抜ける（会を作った人は、抜けられない）
  def destroy
    if @group.user == current_user
      return redirect_to group_path(@group), alert: "会を作った人は、抜けられません", status: :see_other
    end

    status = @group.status_of(current_user)
    current_user.group_users.where(group: @group).destroy_all
    if status == "approved"
      redirect_to groups_path, notice: "会から抜けました", status: :see_other
    else
      redirect_to group_path(@group), notice: "申請を取り消しました", status: :see_other
    end
  end

  private

  def set_group
    @group = Group.find(params[:group_id])
  end
end
