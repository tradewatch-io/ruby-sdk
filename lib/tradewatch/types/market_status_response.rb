# frozen_string_literal: true

module Tradewatch
  module Types
    class MarketStatusResponse < Internal::Types::Model
      field :mic, -> { String }, optional: false, nullable: false
      field :day_of_week, -> { String }, optional: false, nullable: false
      field :is_weekend, -> { Internal::Types::Boolean }, optional: false, nullable: false
      field :is_business_day, -> { Internal::Types::Boolean }, optional: false, nullable: false
      field :status, -> { Tradewatch::Types::Status }, optional: false, nullable: false
      field :is_early_close, -> { Internal::Types::Boolean }, optional: false, nullable: true
      field :local_time, -> { String }, optional: false, nullable: false
      field :open_time, -> { String }, optional: false, nullable: true
      field :close_time, -> { String }, optional: false, nullable: true
      field :holiday_name, -> { String }, optional: true, nullable: false
    end
  end
end
