class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  private

  # ゲストは、見ることと検索だけができる
  def reject_guest
    redirect_to root_path, alert: "ゲストは、この操作をできません" if current_user.guest?
  end
end
