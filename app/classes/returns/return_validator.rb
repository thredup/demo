module Returns
  class ReturnValidator
    def initialize(user, order_products)
      @user = user
      @order_products = order_products
    end

    def validate!
      @order_products.all? do |order_product|
        order_product.order.user_id == @user.id &&
          order_product.order.state == "delivered" &&
          order_product.returned_order_product.nil?
      end
    end
  end
end
