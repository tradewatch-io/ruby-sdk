# frozen_string_literal: true

module Tradewatch
  module Types
    class CryptoConversion < Internal::Types::Model
      field :info, -> { Tradewatch::Types::ConversionInfo }, optional: false, nullable: false
      field :query, -> { Tradewatch::Types::CryptoConversionQuery }, optional: false, nullable: false
      field :result, -> { Integer }, optional: false, nullable: false
    end
  end
end
