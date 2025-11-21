# frozen_string_literal: true

module Tradewatch
  module Types
    class MarketHolidayResponse < Internal::Types::Model
      field :exchange, -> { String }, optional: false, nullable: false
      field :flag, -> { String }, optional: false, nullable: false
      field :mic, -> { String }, optional: false, nullable: false
      field :date, -> { String }, optional: false, nullable: false
      field :day_of_week, -> { String }, optional: false, nullable: false
      field :is_weekend, -> { Internal::Types::Boolean }, optional: false, nullable: false
      field :is_business_day, -> { Internal::Types::Boolean }, optional: false, nullable: false
      field :holiday_name, -> { String }, optional: false, nullable: true
      field :is_early_close, -> { Internal::Types::Boolean }, optional: false, nullable: true
      field :open_time, -> { String }, optional: false, nullable: true
      field :close_time, -> { String }, optional: false, nullable: true
    end
  end
end
