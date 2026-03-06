module Returns
  class ReturnProcessor
    def initialize(user, order_products)
      @user = user
      @order_products = order_products
    end

    def process
      ActiveRecord::Base.transaction do
        @user.returns.create!(return_shipping_fee: Return::RETURN_SHIPPING_FEE).tap do |rtrn|
          @order_products.map do |order_product|
            rtrn.returned_order_products.create!(order_product: order_product)
          end
        end
      end
    end
  end
end
