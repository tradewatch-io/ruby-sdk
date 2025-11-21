# frozen_string_literal: true

module Tradewatch
  module Types
    # A list of cryptocurrency exchanges
    class CryptoExchangesList < Internal::Types::Model
      field :items, -> { Internal::Types::Array[Tradewatch::Types::CryptoExchangeItem] }, optional: false, nullable: false
    end
  end
end
