# frozen_string_literal: true

module Tradewatch
  module Types
    class HistoricalOhlcCandle < Internal::Types::Model
      field :time, -> { Integer }, optional: false, nullable: false
      field :open_ask, -> { Integer }, optional: false, nullable: false
      field :high_ask, -> { Integer }, optional: false, nullable: false
      field :low_ask, -> { Integer }, optional: false, nullable: false
      field :close_ask, -> { Integer }, optional: false, nullable: false
      field :open_bid, -> { Integer }, optional: false, nullable: false
      field :high_bid, -> { Integer }, optional: false, nullable: false
      field :low_bid, -> { Integer }, optional: false, nullable: false
      field :close_bid, -> { Integer }, optional: false, nullable: false
    end
  end
end
