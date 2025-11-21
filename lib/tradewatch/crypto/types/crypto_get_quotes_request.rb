# frozen_string_literal: true

module Tradewatch
  module Crypto
    module Types
      class CryptoGetQuotesRequest < Internal::Types::Model
        field :symbols, -> { String }, optional: false, nullable: false
        field :precision, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
