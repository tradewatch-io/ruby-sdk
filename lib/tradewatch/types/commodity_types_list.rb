# frozen_string_literal: true

module Tradewatch
  module Types
    # A list of commodity types
    class CommodityTypesList < Internal::Types::Model
      field :items, -> { Internal::Types::Array[Tradewatch::Types::CommodityTypeObj] }, optional: false, nullable: false
    end
  end
end
