class Public::UsersController < ApplicationController
  before_action :authenticate_user!, except: [:show]
  before_action :reject_guest, except: [:show]

  # 会員ページ（退会した会員とゲストのページは出さない）
  def show
    @user = User.find(params[:id])
    return redirect_to posts_path if @user.guest? || !@user.is_active

    @posts = @user.posts.includes(:species, :aquarium).with_attached_image.newest.page(params[:page]).per(6)
  end

  # 会員情報の編集（自分の情報だけ）
  def edit
    @user = User.find(current_user.id)
  end

  def update
    @user = User.find(current_user.id)
    if @user.update(user_params)
      redirect_to user_path(@user), notice: "更新しました", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # 退会の確認
  def unsubscribe
  end

  # 退会する
  def withdraw
    current_user.withdraw
    sign_out(:user)
    redirect_to new_user_registration_path, notice: "退会しました", status: :see_other
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :introduction, :profile_image)
  end
end
