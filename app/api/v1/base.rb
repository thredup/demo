module V1
  class Base < Grape::API
    version "v1", using: :path
    format :json
    prefix :api

    mount V1::Orders
    mount V1::Returns
  end
end
