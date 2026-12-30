class Admin::AquariumsController < Admin::BaseController
  # 水族館の一覧と登録（1ページに10件）
  def index
    @aquarium = Aquarium.new
    set_aquariums
  end

  def create
    @aquarium = Aquarium.new(aquarium_params)
    if @aquarium.save
      redirect_to admin_aquariums_path, notice: "登録しました", status: :see_other
    else
      set_aquariums
      render :index, status: :unprocessable_content
    end
  end

  def edit
    @aquarium = Aquarium.find(params[:id])
  end

  def update
    @aquarium = Aquarium.find(params[:id])
    if @aquarium.update(aquarium_params)
      redirect_to admin_aquariums_path, notice: "更新しました", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # 削除（記録か観察会がある水族館は、消せない）
  def destroy
    if Aquarium.find(params[:id]).destroy
      redirect_to admin_aquariums_path, notice: "削除しました", status: :see_other
    else
      redirect_to admin_aquariums_path, alert: "記録か観察会がある水族館は、削除できません", status: :see_other
    end
  end

  private

  def set_aquariums
    @aquariums = Aquarium.includes(:species).order(:id).page(params[:page]).per(10)
  end

  def aquarium_params
    params.require(:aquarium).permit(:name, :address, :latitude, :longitude, :image, species_ids: [])
  end
end
