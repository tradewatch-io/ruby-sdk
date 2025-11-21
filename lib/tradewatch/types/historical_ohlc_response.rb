# frozen_string_literal: true

module Tradewatch
  module Types
    class HistoricalOhlcResponse < Internal::Types::Model
      field :symbol, -> { String }, optional: false, nullable: false
      field :resolution, -> { String }, optional: false, nullable: false
      field :items, -> { Internal::Types::Array[Tradewatch::Types::HistoricalOhlcCandle] }, optional: false, nullable: false
    end
  end
end
