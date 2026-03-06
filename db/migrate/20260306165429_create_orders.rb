class CreateOrders < ActiveRecord::Migration[7.1]
  def change
    create_table :orders do |t|
      t.integer :user_id, null: false
      t.string :state, null: false, default: "purchased"
      t.datetime :delivered_at

      t.timestamps
    end

    add_index :orders, :user_id
    add_index :orders, :state
  end
end
