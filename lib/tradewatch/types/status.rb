# frozen_string_literal: true

module Tradewatch
  module Types
    module Status
      extend Tradewatch::Internal::Types::Enum

      OPEN = "Open"
      CLOSED = "Closed"
    end
  end
end
