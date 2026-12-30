class Supplier < ApplicationRecord
    has_many :purchases, dependent: :restrict_with_error
end
