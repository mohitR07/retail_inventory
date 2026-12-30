class CreateSuppliers < ActiveRecord::Migration[8.0]
  def change
    create_table :suppliers do |t|
      t.string :name
      t.string :phone
      t.text :address

      t.timestamps
    end
  end
end
