class SaleItem < ApplicationRecord
  belongs_to :sale
  belongs_to :product
  before_validation { self.unit_price = product&.selling_price }
validates :quantity, numericality: { only_integer: true, greater_than: 0 }
after_create { product.decrement!(:stock_quantity, quantity) }
end
