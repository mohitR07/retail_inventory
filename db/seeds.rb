category = Category.find_or_create_by!(name: "Grocery")
supplier = Supplier.find_or_create_by!(name: "Sharma Traders") { |s| s.phone = "9000000001" }
customer = Customer.find_or_create_by!(name: "Walk-in Customer") { |c| c.phone = "9000000002" }

products = [["Rice 5kg", 300, 360], ["Sugar 1kg", 38, 45], ["Tea 500g", 180, 220],
            ["Oil 1L", 120, 145], ["Soap", 25, 32], ["Biscuit", 8, 10]].map.with_index do |(name, buy, sell), i|
  Product.find_or_create_by!(sku: "SKU#{i + 1}") do |p|
    p.assign_attributes(name: name, category: category, purchase_price: buy, selling_price: sell)
  end
end

if Sale.none?
  purchase = Purchase.new(supplier: supplier, purchase_date: Date.current - 15)
  products.each { |p| purchase.purchase_items.build(product: p, quantity: 100, unit_price: p.purchase_price) }
  purchase.save!

  (0..9).each do |day|
    sale = Sale.new(customer: customer, sale_date: Date.current - day)
    products.sample(3).each { |p| sale.sale_items.build(product: p, quantity: rand(1..8)) }
    sale.save!
  end
end

low = products.last
low.update!(reorder_level: low.stock_quantity + 5)
