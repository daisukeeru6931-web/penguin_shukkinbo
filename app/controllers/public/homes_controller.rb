class Public::HomesController < ApplicationController
  # トップ（今までの投稿は、新しい順に5件）
  def top
    @posts = Post.for_cards.limit(5)
  end

  def about
  end
end
