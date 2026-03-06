# Seeds for testing purposes

[ReturnedOrderProduct, Return, OrderProduct, Order, Product, User].each do |model|
  model.delete_all
  ActiveRecord::Base.connection.execute("DELETE FROM sqlite_sequence WHERE name='#{model.table_name}'")
end

user = User.create!(email: "email@example.com")

product1 = Product.create!(name: "Zara dress", image_url: "https://example.com/000000001.jpg")
product2 = Product.create!(name: "H&M dress", image_url: "https://example.com/000000002.jpg")
product3 = Product.create!(name: "Gap jeans", image_url: "https://example.com/000000003.jpg")
product4 = Product.create!(name: "Levis jeans", image_url: "https://example.com/000000004.jpg")
product5 = Product.create!(name: "Zara t-shirt", image_url: "https://example.com/000000005.jpg")

user.orders.create!(state: "delivered", delivered_at: Time.now).tap do |order|
  order.order_products.create!(product: product1, price: 1000)
  order.order_products.create!(product: product2, price: 2000)
end

user.orders.create!(state: "delivered", delivered_at: Time.now).tap do |order|
  order.order_products.create!(product: product3, price: 3000)
  order.order_products.create!(product: product4, price: 4000)
end

user.orders.create!(state: "purchased").tap do |order|
  order.order_products.create!(product: product5, price: 1000)
end
