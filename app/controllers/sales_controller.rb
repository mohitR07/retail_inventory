class SalesController < ApplicationController
  def index
    @sales = Sale.includes(:customer).order(sale_date: :desc)
  end

  def show
    @sale = Sale.find(params[:id])
  end

  def new
    @sale = Sale.new(sale_date: Date.current)
    3.times { @sale.sale_items.build }
  end

  def create
    @sale = Sale.new(sale_params)
    if @sale.save
      redirect_to @sale, notice: "Bill saved."
    else
      (3 - @sale.sale_items.size).times { @sale.sale_items.build }
      render :new, status: :unprocessable_entity
    end
  end

  private

  def sale_params
    params.require(:sale).permit(:customer_id, :sale_date,
      sale_items_attributes: [:product_id, :quantity])
  end
end