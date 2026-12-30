class Customer < ApplicationRecord
    has_many :sales, dependent: :restrict_with_error
validates :name, :phone, presence: true
end
