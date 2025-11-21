# frozen_string_literal: true

module Tradewatch
  class Client
    # @param base_url [String, nil]
    # @param api_key [String]
    #
    # @return [void]
    def initialize(api_key:, base_url: nil)
      @raw_client = Tradewatch::Internal::Http::RawClient.new(
        base_url: base_url || Tradewatch::Environment::DEFAULT,
        headers: {
          "X-Fern-Language" => "Ruby",
          "api-key" => api_key.to_s
        }
      )
    end

    # @return [Tradewatch::Account::Client]
    def account
      @account ||= Tradewatch::Account::Client.new(client: @raw_client)
    end

    # @return [Tradewatch::Currencies::Client]
    def currencies
      @currencies ||= Tradewatch::Currencies::Client.new(client: @raw_client)
    end

    # @return [Tradewatch::Crypto::Client]
    def crypto
      @crypto ||= Tradewatch::Crypto::Client.new(client: @raw_client)
    end

    # @return [Tradewatch::Indices::Client]
    def indices
      @indices ||= Tradewatch::Indices::Client.new(client: @raw_client)
    end

    # @return [Tradewatch::Stocks::Client]
    def stocks
      @stocks ||= Tradewatch::Stocks::Client.new(client: @raw_client)
    end

    # @return [Tradewatch::Commodities::Client]
    def commodities
      @commodities ||= Tradewatch::Commodities::Client.new(client: @raw_client)
    end
  end
end
