# frozen_string_literal: true

module Tradewatch
  module Types
    class SymbolsOutFullStocks < Internal::Types::Model
      field :symbol, -> { String }, optional: false, nullable: false
      field :name, -> { String }, optional: false, nullable: false
      field :country, -> { String }, optional: false, nullable: false
      field :description, -> { String }, optional: false, nullable: false
    end
  end
end
