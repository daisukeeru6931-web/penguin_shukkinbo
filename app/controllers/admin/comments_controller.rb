class Admin::CommentsController < Admin::BaseController
  # コメントの一覧（1ページに10件）
  def index
    @comments = Comment.includes(:user, post: [:user, :species]).order(:id).page(params[:page]).per(10)
  end

  def destroy
    Comment.find(params[:id]).destroy
    redirect_to admin_comments_path, notice: "コメントを削除しました", status: :see_other
  end
end
