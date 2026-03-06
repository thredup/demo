module V1
  class Returns < Grape::API
    helpers V1::Helpers::AuthHelpers

    helpers do
      def present_order_products(order_products)
        order_products.map do |order_product|
          {
            id: order_product.id,
            price: order_product.price,
            product: { name: order_product.product.name }
          }
        end
      end

      # Checks if order_products belongs to this user and are valid for return
      def validate_order_products!(order_products)
        validator = ::Returns::ReturnValidator.new(current_user, order_products)

        unless validator.validate!
          throw :error, message: "Invalid order products for return", status: 422
        end
      end
    end

    resource :returns do
      get "/" do
        { 
          returns: current_user.returns.map do |rtrn| 
            {
              id: rtrn.id,
              return_shipping_fee: rtrn.return_shipping_fee,
              order_products: present_order_products(rtrn.order_products)
            }
          end
        }
      end
      
      desc "Fetches a list of returnable order products for the current user"
      get "/returnable_order_products" do
        returnable_orders = current_user.orders.
          where(state: "delivered").
          where("delivered_at > ?", Return::RETURN_WINDOW_DAYS.ago)

        returnable_order_products = returnable_orders.map do |order|
          order.order_products.select do |order_product|
            order_product.returned_order_product.blank?
          end
        end

        { returnable_order_products: present_order_products(returnable_order_products.flatten) }
      end

      desc "Calculations for the return confirmation page"
      params do
        requires :order_product_ids, type: Array[Integer], allow_blank: false
      end
      post "/calculate" do
        order_products = OrderProduct.where(id: params[:order_product_ids])
        validate_order_products!(order_products)

        calculator = ::Returns::ReturnCalculator.new(order_products)
        calculator.calculate.merge(
          { order_products: present_order_products(order_products) }
        )
      end

      desc "Validates and creates a return"
      params do
        requires :order_product_ids, type: Array[Integer], allow_blank: false
      end
      post "/" do
        order_products = OrderProduct.where(id: params[:order_product_ids])
        validate_order_products!(order_products)

        processor = ::Returns::ReturnProcessor.new(current_user, order_products)
        rtrn = processor.process
        { return_id: rtrn.id }
      end
    end
  end
end
