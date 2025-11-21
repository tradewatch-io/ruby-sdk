# frozen_string_literal: true

module Tradewatch
  module Types
    class CryptoConversionQuery < Internal::Types::Model
      field :from, -> { String }, optional: false, nullable: false
      field :to, -> { String }, optional: false, nullable: false
      field :amount, -> { Integer }, optional: true, nullable: false
      field :precision, -> { Integer }, optional: true, nullable: false
    end
  end
end
