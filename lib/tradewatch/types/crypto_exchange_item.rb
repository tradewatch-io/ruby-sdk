# frozen_string_literal: true

module Tradewatch
  module Types
    # A cryptocurrency exchange
    class CryptoExchangeItem < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false
      field :name, -> { String }, optional: false, nullable: false
      field :year_established, -> { Integer }, optional: true, nullable: false
      field :country, -> { String }, optional: false, nullable: true
      field :website, -> { String }, optional: false, nullable: false
    end
  end
end
