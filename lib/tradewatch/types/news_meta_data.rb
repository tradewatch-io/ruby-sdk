# frozen_string_literal: true

module Tradewatch
  module Types
    class NewsMetaData < Internal::Types::Model
      field :markets, -> { Internal::Types::Array[String] }, optional: true, nullable: false
      field :tickets, -> { Internal::Types::Array[String] }, optional: true, nullable: false
      field :hashtags, -> { Internal::Types::Array[String] }, optional: true, nullable: false
    end
  end
end
