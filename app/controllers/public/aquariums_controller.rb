class Public::AquariumsController < ApplicationController
  def show
    @aquarium = Aquarium.find(params[:id])
    @species = @aquarium.species.order(:id)

    # この水族館の記録（1ページに6件）と、種類ごとの件数
    @posts = @aquarium.posts.includes(:user, :species, :aquarium).with_attached_image.newest.page(params[:page]).per(6)
    @post_counts = @aquarium.posts.group(:species_id).count
  end
end
