class OrderProduct < ApplicationRecord
  belongs_to :order
  belongs_to :product
  has_one :returned_order_product, dependent: :destroy

  validates :order_id, :product_id, :price, presence: true
  validates :price, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
end
