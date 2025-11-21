# frozen_string_literal: true

module Tradewatch
  module Types
    class ValidationErrorLocItem < Internal::Types::Model
      extend Tradewatch::Internal::Types::Union

      member -> { String }
      member -> { Integer }
    end
  end
end
