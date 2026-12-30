class CreateSales < ActiveRecord::Migration[8.0]
  def change
    create_table :sales do |t|
      t.references :customer, null: false, foreign_key: true
      t.date :sale_date
      t.decimal :total_amount, precision: 10, scale: 2

      t.timestamps
    end
  end
end
