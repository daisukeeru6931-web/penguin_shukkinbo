class Public::SessionsController < Devise::SessionsController
  before_action :reject_withdrawn_user, only: [:create]

  # ゲストログイン
  def guest_sign_in
    sign_in(:user, User.guest)
    redirect_to posts_path, notice: "ゲストとしてログインしました"
  end

  protected

  # ログインしたあとに進む画面
  def after_sign_in_path_for(resource)
    resource.guest? ? posts_path : user_path(resource)
  end

  private

  # 退会した会員は、新規登録の画面に移す
  def reject_withdrawn_user
    user = User.find_by(email: params.dig(:user, :email).to_s.strip.downcase)
    return if user.nil? || user.is_active
    return unless user.valid_password?(params.dig(:user, :password).to_s)

    redirect_to new_user_registration_path, alert: "退会済みのアカウントです"
  end
end
