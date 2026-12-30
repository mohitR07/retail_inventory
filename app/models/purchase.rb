class Purchase < ApplicationRecord
    belongs_to :supplier
has_many :purchase_items, dependent: :destroy
accepts_nested_attributes_for :purchase_items, reject_if: ->(a) { a["product_id"].blank? }
validates :purchase_date, :purchase_items, presence: true
before_save { self.total_amount = purchase_items.sum { |i| i.quantity * i.unit_price } }
end
