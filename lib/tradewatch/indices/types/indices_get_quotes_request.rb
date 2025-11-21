# frozen_string_literal: true

module Tradewatch
  module Indices
    module Types
      class IndicesGetQuotesRequest < Internal::Types::Model
        field :symbols, -> { String }, optional: false, nullable: false
        field :precision, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
