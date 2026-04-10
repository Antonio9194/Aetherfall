class GearsController < ApplicationController
  before_action :set_shop
  def index
  end

  def show
  end

  def new
    @gear = @shop.gears.new
  end

  def create
    @gear = @shop.gears.new(gear_params)
    if @gear.save
      redirect_to shop_path(@shop)
    else
      flash[:alert] = "Something went wrong"
      render :new
    end
  end

  def edit
    @gear = @shop.gears.find(params[:id])
  end

  def update
    @gear = @shop.gears.find(params[:id])
    if @gear.update(gear_params)
      redirect_to shop_path(@shop)
    else
      flash[:alert] = "Something went wrong"
      render :edit
    end
  end

  def destroy
    @gear =@shop.gears.find(params[:id])
    @gear.destroy
    redirect_to shop_path(@shop)
  end

  private

  def gear_params
    params.require(:gear).permit(:name, :gear_type, :rarity)
  end

  def set_shop
    @shop = Shop.find(params[:shop_id])
  end
end
