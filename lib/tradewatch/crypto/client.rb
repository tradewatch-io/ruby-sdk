# frozen_string_literal: true

module Tradewatch
  module Crypto
    class Client
      # @param client [Tradewatch::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Convert one symbol to another
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :from
      # @option params [String] :to
      # @option params [Integer, nil] :amount
      # @option params [Integer, nil] :precision
      #
      # @return [Tradewatch::Types::CryptoConversion]
      def convert(request_options: {}, **params)
        params = Tradewatch::Internal::Types::Utils.normalize_keys(params)
        query_param_names = %i[amount precision]
        query_params = {}
        query_params["amount"] = params[:amount] if params.key?(:amount)
        query_params["precision"] = params[:precision] if params.key?(:precision)
        params = params.except(*query_param_names)

        request = Tradewatch::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "crypto/convert/#{params[:from]}/#{params[:to]}",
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
          Tradewatch::Types::CryptoConversion.load(response.body)
        else
          error_class = Tradewatch::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Get list of available cryptocurrency exchanges
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Tradewatch::Types::CryptoExchangesList]
      def get_exchanges(request_options: {}, **params)
        Tradewatch::Internal::Types::Utils.normalize_keys(params)
        request = Tradewatch::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "crypto/exchanges",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Tradewatch::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Tradewatch::Types::CryptoExchangesList.load(response.body)
        else
          error_class = Tradewatch::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Get the last quote tick for the provided symbols.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :symbols
      # @option params [Integer, nil] :precision
      #
      # @return [Tradewatch::Types::LastQuotes]
      def get_quotes(request_options: {}, **params)
        params = Tradewatch::Internal::Types::Utils.normalize_keys(params)
        query_param_names = %i[symbols precision]
        query_params = {}
        query_params["symbols"] = params[:symbols] if params.key?(:symbols)
        query_params["precision"] = params[:precision] if params.key?(:precision)
        params.except(*query_param_names)

        request = Tradewatch::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "crypto/quotes",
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
          Tradewatch::Types::LastQuotes.load(response.body)
        else
          error_class = Tradewatch::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Get the last quote tick for the provided symbol.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :symbol
      # @option params [Integer, nil] :precision
      #
      # @return [Tradewatch::Types::LastQuote]
      def get_quote(request_options: {}, **params)
        params = Tradewatch::Internal::Types::Utils.normalize_keys(params)
        query_param_names = %i[symbol precision]
        query_params = {}
        query_params["symbol"] = params[:symbol] if params.key?(:symbol)
        query_params["precision"] = params[:precision] if params.key?(:precision)
        params.except(*query_param_names)

        request = Tradewatch::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "crypto/quote",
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
          Tradewatch::Types::LastQuote.load(response.body)
        else
          error_class = Tradewatch::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Get list of available symbols
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer, nil] :size
      # @option params [String, nil] :mode
      # @option params [String, nil] :type
      # @option params [String, nil] :country
      # @option params [String, nil] :cursor
      #
      # @return [Tradewatch::Types::CursorPageTCustomizedSymbolsOutFull]
      def get_symbols(request_options: {}, **params)
        params = Tradewatch::Internal::Types::Utils.normalize_keys(params)
        query_param_names = %i[size mode type country cursor]
        query_params = {}
        query_params["size"] = params[:size] if params.key?(:size)
        query_params["mode"] = params[:mode] if params.key?(:mode)
        query_params["type"] = params[:type] if params.key?(:type)
        query_params["country"] = params[:country] if params.key?(:country)
        query_params["cursor"] = params[:cursor] if params.key?(:cursor)
        params.except(*query_param_names)

        request = Tradewatch::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "crypto/symbols",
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
          Tradewatch::Types::CursorPageTCustomizedSymbolsOutFull.load(response.body)
        else
          error_class = Tradewatch::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Get recent crypto insights.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :cursor
      # @option params [Integer, nil] :size
      #
      # @return [Tradewatch::Types::CursorPageTCustomizedNewsOut]
      def get_insights(request_options: {}, **params)
        params = Tradewatch::Internal::Types::Utils.normalize_keys(params)
        query_param_names = %i[cursor size]
        query_params = {}
        query_params["cursor"] = params[:cursor] if params.key?(:cursor)
        query_params["size"] = params[:size] if params.key?(:size)
        params.except(*query_param_names)

        request = Tradewatch::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "crypto/insights",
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
          Tradewatch::Types::CursorPageTCustomizedNewsOut.load(response.body)
        else
          error_class = Tradewatch::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Get historical OHLC candles for a symbol in a selected resolution and time range.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :symbol
      # @option params [Tradewatch::Types::HistoricalDataResolution] :resolution
      # @option params [Integer] :start
      # @option params [Integer] :end_
      #
      # @return [Tradewatch::Types::HistoricalOhlcResponse]
      def get_historical_ohlc(request_options: {}, **params)
        params = Tradewatch::Internal::Types::Utils.normalize_keys(params)
        query_param_names = %i[resolution start end_]
        query_params = {}
        query_params["resolution"] = params[:resolution] if params.key?(:resolution)
        query_params["start"] = params[:start] if params.key?(:start)
        query_params["end"] = params[:end_] if params.key?(:end_)
        params = params.except(*query_param_names)

        request = Tradewatch::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "crypto/#{params[:symbol]}/ohlc",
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
          Tradewatch::Types::HistoricalOhlcResponse.load(response.body)
        else
          error_class = Tradewatch::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Get raw historical ticks for a symbol in a selected time range using cursor pagination.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :symbol
      # @option params [Integer] :start
      # @option params [Integer] :end_
      # @option params [String, nil] :cursor
      # @option params [Integer, nil] :limit
      #
      # @return [Tradewatch::Types::CursorPageTCustomizedHistoricalRawTick]
      def get_historical_ticks(request_options: {}, **params)
        params = Tradewatch::Internal::Types::Utils.normalize_keys(params)
        query_param_names = %i[start end_ cursor limit]
        query_params = {}
        query_params["start"] = params[:start] if params.key?(:start)
        query_params["end"] = params[:end_] if params.key?(:end_)
        query_params["cursor"] = params[:cursor] if params.key?(:cursor)
        query_params["limit"] = params[:limit] if params.key?(:limit)
        params = params.except(*query_param_names)

        request = Tradewatch::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "crypto/#{params[:symbol]}/ticks",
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
          Tradewatch::Types::CursorPageTCustomizedHistoricalRawTick.load(response.body)
        else
          error_class = Tradewatch::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
