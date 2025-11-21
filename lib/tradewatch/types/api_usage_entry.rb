# frozen_string_literal: true

module Tradewatch
  module Types
    # Usage history entry
    class APIUsageEntry < Internal::Types::Model
      field :requests, -> { Integer }, optional: false, nullable: false
      field :data, -> { Tradewatch::Types::APIUsageDataTransfer }, optional: false, nullable: false
    end
  end
end
