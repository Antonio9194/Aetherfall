class ShopsController < ApplicationController
  before_action :authenticate_user!
  def index
  end

  def show
    @shop = Shop.find(params[:id])
    @gears = @shop.gears

    @gears = @gears.where(rarity: params[:rarity]) if params[:rarity].present?
    @gears = @gears.where(gear_type: params[:gear_type]) if params[:gear_type].present?
  end

  def new
    @shop = Shop.new
  end

  def create
    @shop = current_user.shops.new(shop_params)
    if @shop.save
      redirect_to guilds_path
    else
      flash[:alert] = "Something went wrong"
      render :new
    end
  end

  def edit
    @shop = Shop.find(params[:id])
  end

  def update
    @shop = Shop.find(params[:id])
    if @shop.update(shop_params)
      redirect_to guilds_path
    else
      flash[:alert] = "Something went wrong"
      render :edit
    end
  end

  def destroy
    @shop = Shop.find(params[:id])
    @shop.destroy
    redirect_to guilds_path
  end

  private

  def shop_params
    params.require(:shop).permit(:name)
  end
end
