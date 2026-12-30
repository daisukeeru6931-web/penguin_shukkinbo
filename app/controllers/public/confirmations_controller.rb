class Public::ConfirmationsController < ApplicationController
  before_action :authenticate_user!, only: [:create]
  before_action :reject_guest, only: [:create]

  # メールのリンクを押したとき：メールアドレスを確認済みにする
  def show
    user = User.confirm_by_token(params[:confirmation_token])
    path = registered? ? user_path(current_user) : new_user_session_path
    if user.errors.empty?
      redirect_to path, notice: "メールアドレスを確認しました"
    else
      redirect_to path, alert: "このリンクは、期限が切れているか、もう使えません"
    end
  end

  # 確認のメールを、もう一度送る
  def create
    current_user.resend_confirmation_instructions
    redirect_to user_path(current_user), notice: "確認のメールを送りました", status: :see_other
  end
end
