# frozen_string_literal: true

module Tradewatch
  module Types
    class LastQuote < Internal::Types::Model
      field :symbol, -> { String }, optional: false, nullable: false
      field :ask, -> { Integer }, optional: false, nullable: false
      field :bid, -> { Integer }, optional: false, nullable: false
      field :mid, -> { Integer }, optional: false, nullable: false
      field :timestamp, -> { Integer }, optional: false, nullable: false
    end
  end
end
