# frozen_string_literal: true

module Tradewatch
  module Types
    # Data transfer
    class APIUsageDataTransfer < Internal::Types::Model
      field :request, -> { Integer }, optional: false, nullable: false
      field :response, -> { Integer }, optional: false, nullable: false
    end
  end
end
