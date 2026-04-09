class AdventurersController < ApplicationController
  before_action :set_guild
  def index
    @adventurers = @guild.adventurers
  end

  def show
    @adventurer = @guild.adventurers.find(params[:id])
  end

  def new
    @adventurer = @guild.adventurers.new
  end

  def create
    @adventurer = @guild.adventurers.new(adventurer_params)
    if @adventurer.save
      redirect_to guild_path(@guild)
    else
      flash[:alert] = "Somethign went wrong"
      render :new
    end
  end

  def edit
    @adventurer = @guild.adventurers.find(params[:id])
  end

  def update
    @adventurer = @guild.adventurers.find(params[:id])
    if @adventurer.update(adventurer_params)
      redirect_to guild_path(@guild)
    else
      flash[:alert] = "Something went wrong"
      render :edit
    end
  end

  def destroy
    @adventurer = @guild.adventurers.find(params[:id])
    @adventurer.destroy
    redirect_to guild_path(@guild)
  end

  private

  def adventurer_params
    params.require(:adventurer).permit(:name, :class_type, :level)
  end

  def set_guild
    @guild = Guild.find(params[:guild_id])
  end
end
