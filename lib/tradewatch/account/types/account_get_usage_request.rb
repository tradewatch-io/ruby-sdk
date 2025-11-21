# frozen_string_literal: true

module Tradewatch
  module Account
    module Types
      class AccountGetUsageRequest < Internal::Types::Model
        field :limit, -> { Integer }, optional: true, nullable: false
        field :interval, -> { Tradewatch::Types::AccountUsageStatisticsInterval }, optional: true, nullable: false
      end
    end
  end
end
