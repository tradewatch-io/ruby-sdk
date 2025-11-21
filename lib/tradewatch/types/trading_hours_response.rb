# frozen_string_literal: true

module Tradewatch
  module Types
    class TradingHoursResponse < Internal::Types::Model
      field :mic, -> { String }, optional: false, nullable: false
      field :date, -> { String }, optional: false, nullable: false
      field :day_of_week, -> { String }, optional: false, nullable: false
      field :is_early_close, -> { Internal::Types::Boolean }, optional: false, nullable: false
      field :open_time, -> { String }, optional: false, nullable: false
      field :close_time, -> { String }, optional: false, nullable: false
      field :holiday_name, -> { String }, optional: false, nullable: true
    end
  end
end
