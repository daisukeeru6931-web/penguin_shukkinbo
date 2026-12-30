class Public::PostsController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :reject_guest, except: [:index, :show]
  before_action :set_my_post, only: [:edit, :update, :destroy]

  # 会えた記録の一覧（1ページに6件）
  def index
    @posts = Post.includes(:user, :species, :aquarium).with_attached_image.newest.page(params[:page]).per(6)
  end

  def show
    @post = Post.find(params[:id])
  end

  # 投稿の画面（地図から進んだときは、水族館が最初から入る）
  def new
    @post = Post.new(aquarium_id: params[:aquarium_id])
  end

  def create
    @post = Post.new(post_params)
    @post.user = current_user
    if @post.save
      redirect_to post_path(@post), notice: "投稿しました", status: :see_other
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    if @post.update(post_params)
      redirect_to post_path(@post), notice: "更新しました", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @post.destroy
    redirect_to posts_path, notice: "削除しました", status: :see_other
  end

  private

  # 自分の記録だけを取り出す（他の人の記録は、編集も削除もできない）
  def set_my_post
    @post = current_user.posts.find_by(id: params[:id])
    redirect_to posts_path, alert: "編集と削除ができるのは、自分の記録だけです" if @post.nil?
  end

  def post_params
    params.require(:post).permit(:aquarium_id, :species_id, :met_on, :body, :image)
  end
end
