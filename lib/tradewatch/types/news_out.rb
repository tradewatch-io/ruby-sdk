# frozen_string_literal: true

module Tradewatch
  module Types
    class NewsOut < Internal::Types::Model
      field :timestamp, -> { Integer }, optional: false, nullable: false
      field :content, -> { String }, optional: false, nullable: false
      field :meta_data, -> { Tradewatch::Types::NewsMetaData }, optional: false, nullable: false
    end
  end
end
