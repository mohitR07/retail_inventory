class Sale < ApplicationRecord
  belongs_to :customer
  has_many :sale_items, dependent: :destroy
accepts_nested_attributes_for :sale_items, reject_if: ->(a) { a["product_id"].blank? }
validates :sale_date, :sale_items, presence: true
validate :enough_stock
before_save { self.total_amount = sale_items.sum { |i| i.quantity * i.unit_price } }

private

def enough_stock
  sale_items.group_by(&:product).each do |product, items|
    next unless product
    if items.sum { |i| i.quantity.to_i } > product.stock_quantity
      errors.add(:base, "#{product.name}: sirf #{product.stock_quantity} stock mein hai")
    end
  end
end
end
