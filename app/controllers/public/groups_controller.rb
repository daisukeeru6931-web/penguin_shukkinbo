class Public::GroupsController < ApplicationController
  before_action :authenticate_user!
  before_action :reject_non_member, except: [:index, :show]
  before_action :set_my_group, only: [:edit, :update]

  # 会の一覧（名前で探せる。1ページに10件）
  def index
    @name = params[:name].to_s.strip
    @groups = Group.includes(:group_users).with_attached_image.order(id: :desc)
    @groups = @groups.where("name LIKE ? ESCAPE '!'", Group.like_word(@name)) if @name.present?
    @groups = @groups.page(params[:page]).per(10)
  end

  def show
    @group = Group.find(params[:id])
    @status = @group.status_of(current_user)
    @members = @group.members.with_attached_profile_image
  end

  def new
    @group = Group.new
  end

  def create
    @group = Group.new(group_params)
    @group.user = current_user
    if @group.save
      redirect_to group_path(@group), notice: "会を作成しました", status: :see_other
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    if @group.update(group_params)
      redirect_to group_path(@group), notice: "更新しました", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  private

  # 自分が作った会だけを取り出す
  def set_my_group
    @group = current_user.groups.find_by(id: params[:id])
    redirect_to groups_path, alert: "編集できるのは、会を作った人だけです" if @group.nil?
  end

  def group_params
    params.require(:group).permit(:name, :introduction, :rule, :image)
  end
end
