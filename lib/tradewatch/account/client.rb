# frozen_string_literal: true

module Tradewatch
  module Account
    class Client
      # @param client [Tradewatch::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Get the usage statistics of your API account
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer, nil] :limit
      # @option params [Tradewatch::Types::AccountUsageStatisticsInterval, nil] :interval
      #
      # @return [Hash[String, Object]]
      def get_usage(request_options: {}, **params)
        params = Tradewatch::Internal::Types::Utils.normalize_keys(params)
        query_param_names = %i[limit interval]
        query_params = {}
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["interval"] = params[:interval] if params.key?(:interval)
        params.except(*query_param_names)

        request = Tradewatch::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "usage",
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Tradewatch::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Tradewatch::Types::AccountUsageStatisticsInput.load(response.body)
        else
          error_class = Tradewatch::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
