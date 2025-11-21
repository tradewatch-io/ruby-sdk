# frozen_string_literal: true

module Tradewatch
  module Stocks
    module Types
      class StocksGetMarketHolidaysRequest < Internal::Types::Model
        field :mic, -> { String }, optional: true, nullable: false
        field :start, -> { String }, optional: false, nullable: false
        field :end_, -> { String }, optional: false, nullable: false, api_name: "end"
      end
    end
  end
end
