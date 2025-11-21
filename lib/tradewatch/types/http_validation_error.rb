# frozen_string_literal: true

module Tradewatch
  module Types
    class HTTPValidationError < Internal::Types::Model
      field :detail, -> { Internal::Types::Array[Tradewatch::Types::ValidationError] }, optional: true, nullable: false
    end
  end
end
