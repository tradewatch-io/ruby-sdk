# frozen_string_literal: true

module Tradewatch
  module Types
    class CommodityTypeObj < Internal::Types::Model
      field :symbol, -> { String }, optional: false, nullable: false
    end
  end
end
