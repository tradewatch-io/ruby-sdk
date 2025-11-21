# frozen_string_literal: true

module Tradewatch
  module Types
    class ErrorDetails < Internal::Types::Model
      field :code, -> { Integer }, optional: false, nullable: false
      field :message, -> { String }, optional: false, nullable: false
    end
  end
end
