class CreateReturns < ActiveRecord::Migration[7.1]
  def change
    create_table :returns do |t|
      t.integer :user_id, null: false
      t.integer :return_shipping_fee, null: false

      t.timestamps
    end

    add_index :returns, :user_id
  end
end
