# frozen_string_literal: true

module Tradewatch
  module Stocks
    class Client
      # @param client [Tradewatch::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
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
          path: "stocks/quotes",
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
          path: "stocks/quote",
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
      # @return [Tradewatch::Types::CursorPageTCustomizedSymbolsOutFullStocks]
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
          path: "stocks/symbols",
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
          Tradewatch::Types::CursorPageTCustomizedSymbolsOutFullStocks.load(response.body)
        else
          error_class = Tradewatch::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Get recent stocks insights.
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
          path: "stocks/insights",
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

      # Get list of available countries
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Tradewatch::Types::CountriesList]
      def stock_get_countries(request_options: {}, **params)
        Tradewatch::Internal::Types::Utils.normalize_keys(params)
        request = Tradewatch::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "stocks/countries",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Tradewatch::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Tradewatch::Types::CountriesList.load(response.body)
        else
          error_class = Tradewatch::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Get details about the markets available in this API.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :mic
      #
      # @return [Array[Tradewatch::Types::MarketResponse]]
      def get_markets(request_options: {}, **params)
        params = Tradewatch::Internal::Types::Utils.normalize_keys(params)
        query_param_names = %i[mic]
        query_params = {}
        query_params["mic"] = params[:mic] if params.key?(:mic)
        params.except(*query_param_names)

        request = Tradewatch::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "stocks/markets",
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Tradewatch::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Tradewatch::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # Get the current status (open or closed) of a market. It takes holidays and half-days into account but does not
      # factor in circuit breakers or halts.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :mic
      #
      # @return [Array[Tradewatch::Types::MarketStatusResponse]]
      def get_market_status(request_options: {}, **params)
        params = Tradewatch::Internal::Types::Utils.normalize_keys(params)
        query_param_names = %i[mic]
        query_params = {}
        query_params["mic"] = params[:mic] if params.key?(:mic)
        params.except(*query_param_names)

        request = Tradewatch::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "stocks/markets/status",
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Tradewatch::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Tradewatch::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # Get trading hours. It takes half-days into account.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :mic
      # @option params [String] :start
      # @option params [String] :end_
      #
      # @return [Array[Tradewatch::Types::TradingHoursResponse]]
      def get_trading_hours(request_options: {}, **params)
        params = Tradewatch::Internal::Types::Utils.normalize_keys(params)
        query_param_names = %i[mic start end_]
        query_params = {}
        query_params["mic"] = params[:mic] if params.key?(:mic)
        query_params["start"] = params[:start] if params.key?(:start)
        query_params["end"] = params[:end_] if params.key?(:end_)
        params.except(*query_param_names)

        request = Tradewatch::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "stocks/markets/hours",
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Tradewatch::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Tradewatch::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # Get market holidays. It takes half-days into account.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :mic
      # @option params [String] :start
      # @option params [String] :end_
      #
      # @return [Array[Tradewatch::Types::MarketHolidayResponse]]
      def get_market_holidays(request_options: {}, **params)
        params = Tradewatch::Internal::Types::Utils.normalize_keys(params)
        query_param_names = %i[mic start end_]
        query_params = {}
        query_params["mic"] = params[:mic] if params.key?(:mic)
        query_params["start"] = params[:start] if params.key?(:start)
        query_params["end"] = params[:end_] if params.key?(:end_)
        params.except(*query_param_names)

        request = Tradewatch::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "stocks/markets/holidays",
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Tradewatch::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Tradewatch::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :symbol
      #
      # @return [Tradewatch::Types::StockDataFlatResponse]
      def get_stock_data(request_options: {}, **params)
        params = Tradewatch::Internal::Types::Utils.normalize_keys(params)
        request = Tradewatch::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "stocks/#{params[:symbol]}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Tradewatch::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Tradewatch::Types::StockDataFlatResponse.load(response.body)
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
          path: "stocks/#{params[:symbol]}/ohlc",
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
          path: "stocks/#{params[:symbol]}/ticks",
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
