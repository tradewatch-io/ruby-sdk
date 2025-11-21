# frozen_string_literal: true

module Tradewatch
  module Types
    class CursorPageTCustomizedSymbolsOutFull < Internal::Types::Model
      field :items, -> { Internal::Types::Array[Tradewatch::Types::SymbolsOutFull] }, optional: false, nullable: false
      field :total, -> { Integer }, optional: true, nullable: false
      field :current_page, -> { String }, optional: true, nullable: false
      field :current_page_backwards, -> { String }, optional: true, nullable: false
      field :previous_page, -> { String }, optional: true, nullable: false
      field :next_page, -> { String }, optional: true, nullable: false
    end
  end
end
