class Public::SearchesController < ApplicationController
  before_action :authenticate_user!

  # 検索結果（range：記録なら post、会員なら user。word：キーワード）
  def index
    @range = params[:range] == "user" ? "user" : "post"
    @word = params[:word].to_s.gsub(/\A[[:space:]]+|[[:space:]]+\z/, "")
    return if @word.empty?

    if @range == "user"
      @users = User.search_for(@word).includes(:posts).with_attached_profile_image.order(:id).page(params[:page]).per(10)
    else
      @posts = Post.search_for(@word).for_cards.page(params[:page]).per(6)
      # キーワードが当てはまる種類と、その種類に会える水族館
      @species = Species.where("name LIKE ? ESCAPE '!'", Species.like_word(@word)).includes(:aquariums).order(:id)
    end
  end
end
