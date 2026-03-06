class Return < ApplicationRecord
  RETURN_SHIPPING_FEE = 1000
  RETURN_WINDOW_DAYS = 14.days

  belongs_to :user
  has_many :returned_order_products, dependent: :destroy
  has_many :order_products, through: :returned_order_products

  validates :user_id, :return_shipping_fee, presence: true
  validates :return_shipping_fee, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
end
