# frozen_string_literal: true

module Tradewatch
  module Stocks
    module Types
      class StocksGetMarketsRequest < Internal::Types::Model
        field :mic, -> { String }, optional: true, nullable: false
      end
    end
  end
end
