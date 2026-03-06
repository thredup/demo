class CreateReturnedOrderProducts < ActiveRecord::Migration[7.1]
  def change
    create_table :returned_order_products do |t|
      t.integer :return_id, null: false
      t.integer :order_product_id, null: false

      t.timestamps
    end

    add_index :returned_order_products, :return_id
    add_index :returned_order_products, :order_product_id
  end
end
