class Order < ApplicationRecord
  belongs_to :user
  has_many :order_products, dependent: :destroy
  has_many :products, through: :order_products

  enum :state, { purchased: "purchased", shipped: "shipped", delivered: "delivered" }

  validates :user_id, :state, presence: true
  validates :state, inclusion: { in: states.keys }
  validates :delivered_at, presence: true, if: -> { state == "delivered" }
end
