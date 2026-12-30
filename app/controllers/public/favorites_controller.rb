class Public::FavoritesController < ApplicationController
  before_action :authenticate_user!
  before_action :reject_non_member

  # いいねした記録の一覧（自分がいいねした記録だけ）
  def index
    @posts = Post.where(id: current_user.favorites.select(:post_id)).for_cards.page(params[:page]).per(6)
  end

  # いいねを付ける
  def create
    @post = Post.find(params[:post_id])
    current_user.favorites.find_or_create_by!(post: @post)
    replace_button
  end

  # いいねを取り消す
  def destroy
    @post = Post.find(params[:post_id])
    current_user.favorites.where(post: @post).destroy_all
    replace_button
  end

  private

  # 画面を切り替えずに、いいねのボタンだけを入れ替える
  def replace_button
    render turbo_stream: turbo_stream.replace("favorite_#{@post.id}", partial: "public/favorites/button", locals: { post: @post.reload })
  end
end
