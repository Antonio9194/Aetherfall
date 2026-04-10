class ShopsController < ApplicationController
  def index
  end

  def show
    @shop = Shop.find(params[:id])
    @gears = @shop.gears

    if params[:rarity].present?
      @gears = @gears.where(rarity: params[:rarity])
    end
  end

  def new
    @shop = Shop.new
  end

  def create
    @shop = Shop.new(shop_params)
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
