class Public::MapsController < ApplicationController
  def index
    # 選ぶ欄に並べるもの
    @species = Species.with_attached_image.order(:id)
    @prefectures = Aquarium.order(:id).pluck(:prefecture).uniq

    # 選んでいるもの
    @selected_species = Species.find_by(id: params[:species_id])
    @selected_prefecture = params[:prefecture].presence

    # 左の一覧：選んだものに合う水族館
    @aquariums = Aquarium.includes(:species).with_attached_image.order(:id)
    @aquariums = @aquariums.where(prefecture: @selected_prefecture) if @selected_prefecture
    @aquariums = @aquariums.where(id: @selected_species.aquarium_ids) if @selected_species

    # 地図のピン：種類を選んだときは、合わない水族館も灰色で出すため、全部を取り出す
    @pins = @selected_species ? Aquarium.order(:id) : @aquariums

    # 選んだ種類の記録が、水族館ごとに何件あるか
    @post_counts = @selected_species.posts.group(:aquarium_id).count if @selected_species
  end

  # 水族館を1つ選んだとき
  def show
    @aquarium = Aquarium.find(params[:id])
    @species = @aquarium.species.with_attached_image.order(:id)
    @post = @aquarium.posts.newest.first
  end
end
