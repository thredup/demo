class ReturnedOrderProduct < ApplicationRecord
  belongs_to :return
  belongs_to :order_product

  validates :return_id, :order_product_id, presence: true
  validates :order_product_id, uniqueness: { scope: :return_id }
end
