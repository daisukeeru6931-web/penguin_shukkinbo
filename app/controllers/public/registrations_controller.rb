class Public::RegistrationsController < Devise::RegistrationsController
  before_action :configure_sign_up_params, only: [:create]

  protected

  # 新規登録で、名前も受け取れるようにする
  def configure_sign_up_params
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name])
  end

  # 登録したあとに進む画面
  def after_sign_up_path_for(resource)
    user_path(resource)
  end
end
