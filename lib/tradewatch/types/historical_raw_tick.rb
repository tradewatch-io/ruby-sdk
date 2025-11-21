# frozen_string_literal: true

module Tradewatch
  module Types
    class HistoricalRawTick < Internal::Types::Model
      field :time, -> { String }, optional: false, nullable: false
      field :ask, -> { Integer }, optional: false, nullable: false
      field :bid, -> { Integer }, optional: false, nullable: false
      field :mid, -> { Integer }, optional: false, nullable: false
    end
  end
end
