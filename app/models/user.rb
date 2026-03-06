class User < ApplicationRecord
  has_many :orders
  has_many :returns

  validates :email, presence: true
end
