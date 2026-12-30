class Public::MapsController < ApplicationController
  def index
    @aquariums = Aquarium.includes(:species).order(:id)
  end
end
