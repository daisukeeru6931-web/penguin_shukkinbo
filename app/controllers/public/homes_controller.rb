class Public::HomesController < ApplicationController
  # トップ（地図のピンは全部の水族館、今までの投稿は新しい順に5件）
  def top
    @aquariums = Aquarium.order(:id)
    @posts = Post.for_cards.limit(5)
  end

  def about
  end
end
