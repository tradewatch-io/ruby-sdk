# frozen_string_literal: true

module Tradewatch
  module Internal
    module Types
      module Unknown
        include Tradewatch::Internal::Types::Type

        def coerce(value)
          value
        end
      end
    end
  end
end
