module Returns
  class ReturnCalculator
    def initialize(order_products)
      @order_products = order_products
    end

    def calculate
      {
        return_shipping_fee: Return::RETURN_SHIPPING_FEE,
        total_refund: @order_products.sum(&:price) - Return::RETURN_SHIPPING_FEE
      }
    end
  end
end
