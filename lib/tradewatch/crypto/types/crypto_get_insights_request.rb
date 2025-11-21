# frozen_string_literal: true

module Tradewatch
  module Crypto
    module Types
      class CryptoGetInsightsRequest < Internal::Types::Model
        field :cursor, -> { String }, optional: true, nullable: false
        field :size, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
