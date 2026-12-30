class PurchaseItem < ApplicationRecord
  belongs_to :purchase
  belongs_to :product
  validates :quantity, numericality: { only_integer: true, greater_than: 0 }
validates :unit_price, numericality: { greater_than: 0 }
after_create { product.increment!(:stock_quantity, quantity) }
end
