# frozen_string_literal: true

module Tradewatch
  module Stocks
    module Types
      class StocksGetStockDataRequest < Internal::Types::Model
        field :symbol, -> { String }, optional: false, nullable: false
      end
    end
  end
end
