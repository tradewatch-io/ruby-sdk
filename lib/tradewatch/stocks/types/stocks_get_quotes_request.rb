# frozen_string_literal: true

module Tradewatch
  module Stocks
    module Types
      class StocksGetQuotesRequest < Internal::Types::Model
        field :symbols, -> { String }, optional: false, nullable: false
        field :precision, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
