# frozen_string_literal: true

module Tradewatch
  module Types
    class ValidationError < Internal::Types::Model
      field :loc, -> { Internal::Types::Array[Tradewatch::Types::ValidationErrorLocItem] }, optional: false, nullable: false
      field :msg, -> { String }, optional: false, nullable: false
      field :type, -> { String }, optional: false, nullable: false
    end
  end
end
