class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products do |t|
      t.string :name
      t.string :sku
      t.references :category, null: false, foreign_key: true
      t.decimal :purchase_price, precision: 10, scale: 2
      t.decimal :selling_price, precision: 10, scale: 2
      t.integer :stock_quantity, default: 0, null: false
      t.integer :reorder_level, default: 5, null: false

      t.timestamps
    end
  end
end
