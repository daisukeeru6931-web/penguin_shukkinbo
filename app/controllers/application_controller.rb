class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  helper_method :registered?, :member?

  private

  # 登録した会員としてログインしているか（メールの確認前も含む。ゲストは含めない）
  def registered?
    user_signed_in? && !current_user.guest?
  end

  # 投稿などができる会員か（メールの確認がすんだ会員だけ）
  def member?
    registered? && current_user.confirmed?
  end

  # ゲストは、見ることと検索だけができる
  def reject_guest
    redirect_to root_path, alert: "ゲストは、この操作をできません" if current_user.guest?
  end

  # 投稿などは、ゲストとメールの確認前の会員にはできない
  def reject_non_member
    return if member?
    return reject_guest if current_user.guest?

    redirect_to user_path(current_user), alert: "メールアドレスの確認がすむと、この操作ができます"
  end
end
