# frozen_string_literal: true

module Tradewatch
  module Indices
    module Types
      class IndicesGetInsightsRequest < Internal::Types::Model
        field :cursor, -> { String }, optional: true, nullable: false
        field :size, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
