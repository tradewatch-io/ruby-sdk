# frozen_string_literal: true

module Tradewatch
  module Stocks
    module Types
      class StocksGetHistoricalOhlcRequest < Internal::Types::Model
        field :symbol, -> { String }, optional: false, nullable: false
        field :resolution, -> { Tradewatch::Types::HistoricalDataResolution }, optional: false, nullable: false
        field :start, -> { Integer }, optional: false, nullable: false
        field :end_, -> { Integer }, optional: false, nullable: false, api_name: "end"
      end
    end
  end
end
