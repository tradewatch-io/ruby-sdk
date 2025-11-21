# frozen_string_literal: true

module Tradewatch
  module Currencies
    module Types
      class CurrenciesGetInsightsRequest < Internal::Types::Model
        field :cursor, -> { String }, optional: true, nullable: false
        field :size, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
