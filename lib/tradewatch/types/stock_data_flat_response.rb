# frozen_string_literal: true

module Tradewatch
  module Types
    class StockDataFlatResponse < Internal::Types::Model
      field :symbol, -> { String }, optional: true, nullable: false
    end
  end
end
