# frozen_string_literal: true

module Tradewatch
  module Types
    class MarketResponse < Internal::Types::Model
      field :mic, -> { String }, optional: false, nullable: false
      field :exchange, -> { String }, optional: false, nullable: false
      field :acronym, -> { String }, optional: false, nullable: true
      field :lei, -> { String }, optional: false, nullable: false
      field :url, -> { String }, optional: false, nullable: false
      field :city, -> { String }, optional: false, nullable: false
      field :country, -> { String }, optional: false, nullable: false
      field :country_code, -> { String }, optional: false, nullable: false
      field :flag, -> { String }, optional: false, nullable: false
      field :currency_name, -> { String }, optional: false, nullable: false
      field :currency_code, -> { String }, optional: false, nullable: false
      field :currency_symbol, -> { String }, optional: false, nullable: false
      field :region, -> { String }, optional: false, nullable: false
      field :timezone, -> { String }, optional: false, nullable: false
      field :timezone_abbr, -> { String }, optional: false, nullable: false
      field :utc_offset, -> { String }, optional: false, nullable: false
      field :dst, -> { Internal::Types::Boolean }, optional: false, nullable: false
      field :previous_dst_transition, -> { String }, optional: false, nullable: true
      field :next_dst_transition, -> { String }, optional: false, nullable: true
      field :working_days, -> { Internal::Types::Array[Tradewatch::Types::Weekday] }, optional: false, nullable: false
      field :open_time, -> { String }, optional: false, nullable: false
      field :close_time, -> { String }, optional: false, nullable: false
      field :early_close_time, -> { String }, optional: false, nullable: true
    end
  end
end
