module V1
  module Helpers
    module AuthHelpers
      def current_user
        User.first
      end
    end
  end
end
