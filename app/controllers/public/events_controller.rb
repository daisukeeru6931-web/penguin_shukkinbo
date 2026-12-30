class Public::EventsController < ApplicationController
  before_action :authenticate_user!
  before_action :reject_non_member, except: [:show]
  before_action :set_group
  before_action :reject_other_user, except: [:show]
  before_action :set_event, only: [:show, :edit, :update, :destroy]
  before_action :reject_finished, only: [:edit, :update]

  def show
    @reserved_users = @event.reserved_users.with_attached_profile_image
  end

  def new
    @event = Event.new
  end

  def create
    @event = Event.new(event_params)
    @event.group_id = @group.id
    if @event.save
      redirect_to group_event_path(@group, @event), notice: "観察会を作成しました", status: :see_other
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    if @event.update(event_params)
      redirect_to group_event_path(@group, @event), notice: "更新しました", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @event.destroy
    redirect_to group_path(@group), notice: "観察会を削除しました", status: :see_other
  end

  private

  def set_group
    @group = Group.find(params[:group_id])
  end

  def set_event
    @event = @group.events.find(params[:id])
  end

  # 作成、編集、削除ができるのは、会を作った人だけ
  def reject_other_user
    redirect_to group_path(@group), alert: "この操作ができるのは、会を作った人だけです" unless @group.user == current_user
  end

  # 日時を過ぎた観察会は、編集できない
  def reject_finished
    redirect_to group_event_path(@group, @event), alert: "日時を過ぎた観察会は、編集できません" if @event.finished?
  end

  def event_params
    params.require(:event).permit(:name, :started_at, :aquarium_id, :capacity, :introduction)
  end
end
