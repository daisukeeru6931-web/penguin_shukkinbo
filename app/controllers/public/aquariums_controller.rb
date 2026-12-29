class Public::AquariumsController < ApplicationController
  def show
    @aquarium = Aquarium.find(params[:id])
    @species = @aquarium.species.order(:id)
  end
end