json.extract! product, :id, :name, :sku, :category_id, :purchase_price, :selling_price, :stock_quantity, :reorder_level, :created_at, :updated_at
json.url product_url(product, format: :json)
