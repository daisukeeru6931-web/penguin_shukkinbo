class Admin::SpeciesController < Admin::BaseController
  # 種類の一覧と登録（1ページに10件）
  def index
    @species = Species.new
    set_species_list
  end

  def create
    @species = Species.new(species_params)
    if @species.save
      redirect_to admin_species_index_path, notice: "登録しました", status: :see_other
    else
      set_species_list
      render :index, status: :unprocessable_content
    end
  end

  def edit
    @species = Species.find(params[:id])
  end

  def update
    @species = Species.find(params[:id])
    if @species.update(species_params)
      redirect_to admin_species_index_path, notice: "更新しました", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # 削除（水族館か記録で使っている種類は、消せない）
  def destroy
    if Species.find(params[:id]).destroy
      redirect_to admin_species_index_path, notice: "削除しました", status: :see_other
    else
      redirect_to admin_species_index_path, alert: "水族館か記録で使っている種類は、削除できません", status: :see_other
    end
  end

  private

  def set_species_list
    @species_list = Species.with_attached_image.order(:id).page(params[:page]).per(10)
  end

  def species_params
    params.require(:species).permit(:name, :image)
  end
end
