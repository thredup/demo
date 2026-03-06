class CreateOrderProducts < ActiveRecord::Migration[7.1]
  def change
    create_table :order_products do |t|
      t.integer :order_id, null: false
      t.integer :product_id, null: false
      t.integer :price, null: false

      t.timestamps
    end

    add_index :order_products, :order_id
    add_index :order_products, :product_id
  end
end
