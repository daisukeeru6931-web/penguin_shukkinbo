class Admin::PostsController < Admin::BaseController
  # 記録の一覧（1ページに10件）
  def index
    @posts = Post.includes(:user, :species, :aquarium).with_attached_image.order(:id).page(params[:page]).per(10)
  end

  def destroy
    Post.find(params[:id]).destroy
    redirect_to admin_posts_path, notice: "記録を削除しました", status: :see_other
  end
end
