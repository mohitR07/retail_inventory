class PurchasesController < ApplicationController
  def index
    @purchases = Purchase.includes(:supplier).order(purchase_date: :desc)
  end

  def show
    @purchase = Purchase.find(params[:id])
  end

  def new
    @purchase = Purchase.new(purchase_date: Date.current)
    3.times { @purchase.purchase_items.build }
  end

  def create
    @purchase = Purchase.new(purchase_params)
    if @purchase.save
      redirect_to @purchase, notice: "Purchase saved."
    else
      (3 - @purchase.purchase_items.size).times { @purchase.purchase_items.build }
      render :new, status: :unprocessable_entity
    end
  end

  private

  def purchase_params
    params.require(:purchase).permit(:supplier_id, :purchase_date,
      purchase_items_attributes: [:product_id, :quantity, :unit_price])
  end
end