module V1
  class Orders < Grape::API
    helpers V1::Helpers::AuthHelpers

    resource :orders do
      desc "Return list of orders for current user"
      get "/" do
        orders = current_user.orders.includes(order_products: :product)

        {
          orders: orders.map do |order|
            {
              id: order.id,
              state: order.state,
              order_products: order.order_products.map do |op|
                { id: op.id, price: op.price, product: { name: op.product.name } }
              end
            }
          end
        }
      end
    end
  end
end
