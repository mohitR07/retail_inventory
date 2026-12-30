class DashboardController < ApplicationController
  def index
    @total_sales = Sale.sum(:total_amount)
    @total_purchases = Purchase.sum(:total_amount)
    @product_count = Product.count
    @low_stock = Product.where("stock_quantity <= reorder_level")
    @daily_sales = Sale.group(:sale_date).sum(:total_amount)
    @top_products = SaleItem.joins(:product).group("products.name")
                            .order(Arel.sql("SUM(quantity) DESC")).limit(5).sum(:quantity)
  end
end
