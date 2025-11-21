# frozen_string_literal: true

module Tradewatch
  module Indices
    module Types
      class IndicesGetSymbolsRequest < Internal::Types::Model
        field :size, -> { Integer }, optional: true, nullable: false
        field :mode, -> { String }, optional: true, nullable: false
        field :type, -> { String }, optional: true, nullable: false
        field :country, -> { String }, optional: true, nullable: false
        field :cursor, -> { String }, optional: true, nullable: false
      end
    end
  end
end
