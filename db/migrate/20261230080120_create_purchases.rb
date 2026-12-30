class CreatePurchases < ActiveRecord::Migration[8.0]
  def change
    create_table :purchases do |t|
      t.references :supplier, null: false, foreign_key: true
      t.date :purchase_date
      t.decimal :total_amount, precision: 10, scale: 2

      t.timestamps
    end
  end
end
