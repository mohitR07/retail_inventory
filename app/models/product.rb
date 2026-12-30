class Product < ApplicationRecord
  belongs_to :category
  has_many :purchase_items, dependent: :restrict_with_error
  has_many :sale_items, dependent: :restrict_with_error
end
