class Admin::UsersController < Admin::BaseController
  # 会員の一覧（退会した会員も出す。1ページに10件）
  def index
    @users = User.order(:id).page(params[:page]).per(10)
  end

  def show
    @user = User.find(params[:id])
  end

  # 退会させる（ゲストと、退会した会員には使えない）
  def withdraw
    user = User.find(params[:id])
    if user.guest? || !user.is_active
      return redirect_to admin_user_path(user), alert: "この会員は、退会させられません", status: :see_other
    end

    user.withdraw
    redirect_to admin_users_path, notice: "#{user.name}さんを退会させました", status: :see_other
  end
end
