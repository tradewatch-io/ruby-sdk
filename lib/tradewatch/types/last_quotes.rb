# frozen_string_literal: true

module Tradewatch
  module Types
    class LastQuotes < Internal::Types::Model
      field :items, -> { Internal::Types::Array[Tradewatch::Types::LastQuote] }, optional: false, nullable: false
    end
  end
end
