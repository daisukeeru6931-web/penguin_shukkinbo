class Admin::GroupsController < Admin::BaseController
  # 推しペンギンの会の一覧（1ページに10件）
  def index
    @groups = Group.includes(:user, :group_users).order(:id).page(params[:page]).per(10)
  end

  def destroy
    Group.find(params[:id]).destroy
    redirect_to admin_groups_path, notice: "会を削除しました", status: :see_other
  end
end
