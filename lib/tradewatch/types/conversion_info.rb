# frozen_string_literal: true

module Tradewatch
  module Types
    class ConversionInfo < Internal::Types::Model
      field :timestamp, -> { Integer }, optional: false, nullable: false
      field :rate, -> { Integer }, optional: false, nullable: false
    end
  end
end
