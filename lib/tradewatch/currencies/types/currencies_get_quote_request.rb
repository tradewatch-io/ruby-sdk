# frozen_string_literal: true

module Tradewatch
  module Currencies
    module Types
      class CurrenciesGetQuoteRequest < Internal::Types::Model
        field :symbol, -> { String }, optional: false, nullable: false
        field :precision, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
