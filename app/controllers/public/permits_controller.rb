class Public::PermitsController < ApplicationController
  before_action :authenticate_user!
  before_action :reject_non_member
  before_action :set_my_group

  # 参加申請の一覧（申請中だけ。1ページに10件）
  def index
    @group_users = @group.group_users.applying.includes(user: { profile_image_attachment: :blob }).order(:id).page(params[:page]).per(10)
  end

  # 承認する
  def update
    @group.group_users.applying.find_by(id: params[:id])&.approved!
    redirect_to group_permits_path(@group), notice: "承認しました", status: :see_other
  end

  # 拒否する
  def destroy
    @group.group_users.applying.where(id: params[:id]).destroy_all
    redirect_to group_permits_path(@group), notice: "拒否しました", status: :see_other
  end

  private

  # 見られるのは、会を作った人だけ
  def set_my_group
    @group = current_user.groups.find_by(id: params[:group_id])
    redirect_to groups_path, alert: "見られるのは、会を作った人だけです" if @group.nil?
  end
end
