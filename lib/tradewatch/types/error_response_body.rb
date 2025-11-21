# frozen_string_literal: true

module Tradewatch
  module Types
    class ErrorResponseBody < Internal::Types::Model
      field :error, -> { Tradewatch::Types::ErrorDetails }, optional: false, nullable: false
    end
  end
end
