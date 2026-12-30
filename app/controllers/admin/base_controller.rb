# 管理者側の共通の決まり（管理者としてログインしていないと、開けない）
class Admin::BaseController < ApplicationController
  before_action :authenticate_admin!
  layout "admin"
end
