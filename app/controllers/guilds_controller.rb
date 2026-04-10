class GuildsController < ApplicationController
  def index
    @guilds = Guild.all
    @shops = Shop.all
  end

  def show
    @guild = Guild.find(params[:id])
    @adventurers = @guild.adventurers
  end

  def new
    @guild = Guild.new
  end

  def create
    @guild = Guild.new(guild_params)
    if @guild.save
      redirect_to guilds_path
    else
      flash[:alert] = "Something went wrong"
      render :new
    end
  end

  def edit
    @guild = Guild.find(params[:id])
  end

  def update
    @guild = Guild.find(params[:id])
    if @guild.update(guild_params)
      redirect_to guilds_path
    else
      flash[:alert] = "Something went wrong"
    end
  end

  def destroy
    @guild = Guild.find(params[:id])
    @guild.destroy
    redirect_to root_path
  end

  private

  def guild_params
    params.require(:guild).permit(:name, :realm)
  end
end
