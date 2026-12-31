# frozen_string_literal: true

module Tradewatch
  module Commodities
    module Types
      class CommoditiesGetHistoricalTicksRequest < Internal::Types::Model
        field :symbol, -> { String }, optional: false, nullable: false
        field :start, -> { Integer }, optional: false, nullable: false
        field :end_, -> { Integer }, optional: false, nullable: false, api_name: "end"
        field :cursor, -> { String }, optional: true, nullable: false
        field :limit, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
