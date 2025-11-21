# frozen_string_literal: true

module Tradewatch
  module Types
    # A list of Countries
    class CountriesList < Internal::Types::Model
      field :items, -> { Internal::Types::Array[Tradewatch::Types::CountryObj] }, optional: false, nullable: false
    end
  end
end
