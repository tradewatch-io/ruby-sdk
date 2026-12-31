# Reference
## account
<details><summary><code>client.account.<a href="/lib/tradewatch/account/client.rb">get_usage</a>() -> Internal::Types::Hash[String, Object]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the usage statistics of your API account
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.account.get_usage
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — The number of data points to return (max 168).
    
</dd>
</dl>

<dl>
<dd>

**interval:** `Tradewatch::Types::AccountUsageStatisticsInterval` — The time interval for the usage statistics.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Account::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## currencies
<details><summary><code>client.currencies.<a href="/lib/tradewatch/currencies/client.rb">convert</a>(from, to) -> Tradewatch::Types::Conversion</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Convert one symbol to another
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.currencies.convert(
  from: "EUR",
  to: "USD",
  amount: 1000,
  precision: 2
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**from:** `String` — The symbol you want to convert from.
    
</dd>
</dl>

<dl>
<dd>

**to:** `String` — The symbol you want to convert to.
    
</dd>
</dl>

<dl>
<dd>

**amount:** `Integer` — The amount to be converted.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Integer` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Currencies::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.currencies.<a href="/lib/tradewatch/currencies/client.rb">get_quotes</a>() -> Tradewatch::Types::LastQuotes</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbols.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.currencies.get_quotes(
  symbols: "EURUSD,GBPUSD",
  precision: 4
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbols:** `String` — Comma separated list of symbols.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Integer` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Currencies::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.currencies.<a href="/lib/tradewatch/currencies/client.rb">get_quote</a>() -> Tradewatch::Types::LastQuote</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbol.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.currencies.get_quote(
  symbol: "EURUSD",
  precision: 4
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` — The symbol to get the quote for.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Integer` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Currencies::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.currencies.<a href="/lib/tradewatch/currencies/client.rb">get_symbols</a>() -> Tradewatch::Types::CursorPageTCustomizedSymbolsOutFull</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get list of available symbols
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.currencies.get_symbols
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**size:** `Integer` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**mode:** `String` — The mode of the response.
    
</dd>
</dl>

<dl>
<dd>

**type:** `String` — Type of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**country:** `String` — Country of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Currencies::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.currencies.<a href="/lib/tradewatch/currencies/client.rb">get_insights</a>() -> Tradewatch::Types::CursorPageTCustomizedNewsOut</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get recent currencies insights.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.currencies.get_insights
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**cursor:** `String` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**size:** `Integer` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Currencies::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.currencies.<a href="/lib/tradewatch/currencies/client.rb">get_historical_ohlc</a>(symbol) -> Tradewatch::Types::HistoricalOhlcResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get historical OHLC candles for a symbol in a selected resolution and time range.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.currencies.get_historical_ohlc(
  symbol: "EURUSD",
  resolution: "86400",
  start: 1797206400,
  end_: 1797552000
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**resolution:** `Tradewatch::Types::HistoricalDataResolution` — Resolution in seconds.
    
</dd>
</dl>

<dl>
<dd>

**start:** `Integer` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end_:** `Integer` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Currencies::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.currencies.<a href="/lib/tradewatch/currencies/client.rb">get_historical_ticks</a>(symbol) -> Tradewatch::Types::CursorPageTCustomizedHistoricalRawTick</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get raw historical ticks for a symbol in a selected time range using cursor pagination.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.currencies.get_historical_ticks(
  symbol: "EURUSD",
  start: 1797345000,
  end_: 1797345060
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**start:** `Integer` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end_:** `Integer` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — The number of ticks per page.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Currencies::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## crypto
<details><summary><code>client.crypto.<a href="/lib/tradewatch/crypto/client.rb">convert</a>(from, to) -> Tradewatch::Types::CryptoConversion</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Convert one symbol to another
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.crypto.convert(
  from: "from",
  to: "to"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**from:** `String` — The symbol you want to convert from.
    
</dd>
</dl>

<dl>
<dd>

**to:** `String` — The symbol you want to convert to.
    
</dd>
</dl>

<dl>
<dd>

**amount:** `Integer` — The amount to be converted.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Integer` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Crypto::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.crypto.<a href="/lib/tradewatch/crypto/client.rb">get_exchanges</a>() -> Tradewatch::Types::CryptoExchangesList</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get list of available cryptocurrency exchanges
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.crypto.get_exchanges
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `Tradewatch::Crypto::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.crypto.<a href="/lib/tradewatch/crypto/client.rb">get_quotes</a>() -> Tradewatch::Types::LastQuotes</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbols.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.crypto.get_quotes(
  symbols: "BTCUSD,SOLUSD",
  precision: 2
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbols:** `String` — Comma separated list of symbols.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Integer` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Crypto::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.crypto.<a href="/lib/tradewatch/crypto/client.rb">get_quote</a>() -> Tradewatch::Types::LastQuote</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbol.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.crypto.get_quote(
  symbol: "BTCUSD",
  precision: 2
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` — The symbol to get the quote for.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Integer` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Crypto::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.crypto.<a href="/lib/tradewatch/crypto/client.rb">get_symbols</a>() -> Tradewatch::Types::CursorPageTCustomizedSymbolsOutFull</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get list of available symbols
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.crypto.get_symbols
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**size:** `Integer` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**mode:** `String` — The mode of the response.
    
</dd>
</dl>

<dl>
<dd>

**type:** `String` — Type of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**country:** `String` — Country of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Crypto::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.crypto.<a href="/lib/tradewatch/crypto/client.rb">get_insights</a>() -> Tradewatch::Types::CursorPageTCustomizedNewsOut</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get recent crypto insights.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.crypto.get_insights
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**cursor:** `String` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**size:** `Integer` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Crypto::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.crypto.<a href="/lib/tradewatch/crypto/client.rb">get_historical_ohlc</a>(symbol) -> Tradewatch::Types::HistoricalOhlcResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get historical OHLC candles for a symbol in a selected resolution and time range.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.crypto.get_historical_ohlc(
  symbol: "BTCUSD",
  resolution: "86400",
  start: 1797206400,
  end_: 1797552000
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**resolution:** `Tradewatch::Types::HistoricalDataResolution` — Resolution in seconds.
    
</dd>
</dl>

<dl>
<dd>

**start:** `Integer` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end_:** `Integer` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Crypto::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.crypto.<a href="/lib/tradewatch/crypto/client.rb">get_historical_ticks</a>(symbol) -> Tradewatch::Types::CursorPageTCustomizedHistoricalRawTick</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get raw historical ticks for a symbol in a selected time range using cursor pagination.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.crypto.get_historical_ticks(
  symbol: "BTCUSD",
  start: 1797345000,
  end_: 1797345060
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**start:** `Integer` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end_:** `Integer` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — The number of ticks per page.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Crypto::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## indices
<details><summary><code>client.indices.<a href="/lib/tradewatch/indices/client.rb">get_quotes</a>() -> Tradewatch::Types::LastQuotes</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbols.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.indices.get_quotes(
  symbols: "SP500,NAS100",
  precision: 2
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbols:** `String` — Comma separated list of symbols.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Integer` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Indices::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.indices.<a href="/lib/tradewatch/indices/client.rb">get_quote</a>() -> Tradewatch::Types::LastQuote</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbol.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.indices.get_quote(
  symbol: "SP500",
  precision: 2
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` — The symbol to get the quote for.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Integer` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Indices::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.indices.<a href="/lib/tradewatch/indices/client.rb">get_symbols</a>() -> Tradewatch::Types::CursorPageTCustomizedSymbolsOutFull</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get list of available symbols
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.indices.get_symbols
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**size:** `Integer` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**mode:** `String` — The mode of the response.
    
</dd>
</dl>

<dl>
<dd>

**type:** `String` — Type of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**country:** `String` — Country of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Indices::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.indices.<a href="/lib/tradewatch/indices/client.rb">get_insights</a>() -> Tradewatch::Types::CursorPageTCustomizedNewsOut</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get recent indices insights.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.indices.get_insights
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**cursor:** `String` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**size:** `Integer` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Indices::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.indices.<a href="/lib/tradewatch/indices/client.rb">get_historical_ohlc</a>(symbol) -> Tradewatch::Types::HistoricalOhlcResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get historical OHLC candles for a symbol in a selected resolution and time range.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.indices.get_historical_ohlc(
  symbol: "SP500",
  resolution: "86400",
  start: 1797206400,
  end_: 1797552000
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**resolution:** `Tradewatch::Types::HistoricalDataResolution` — Resolution in seconds.
    
</dd>
</dl>

<dl>
<dd>

**start:** `Integer` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end_:** `Integer` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Indices::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.indices.<a href="/lib/tradewatch/indices/client.rb">get_historical_ticks</a>(symbol) -> Tradewatch::Types::CursorPageTCustomizedHistoricalRawTick</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get raw historical ticks for a symbol in a selected time range using cursor pagination.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.indices.get_historical_ticks(
  symbol: "SP500",
  start: 1797345000,
  end_: 1797345060
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**start:** `Integer` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end_:** `Integer` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — The number of ticks per page.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Indices::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## stocks
<details><summary><code>client.stocks.<a href="/lib/tradewatch/stocks/client.rb">get_quotes</a>() -> Tradewatch::Types::LastQuotes</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbols.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.stocks.get_quotes(
  symbols: "AAPL,MSFT",
  precision: 2
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbols:** `String` — Comma separated list of symbols.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Integer` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Stocks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/lib/tradewatch/stocks/client.rb">get_quote</a>() -> Tradewatch::Types::LastQuote</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbol.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.stocks.get_quote(
  symbol: "AAPL",
  precision: 2
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` — The symbol to get the quote for.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Integer` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Stocks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/lib/tradewatch/stocks/client.rb">get_symbols</a>() -> Tradewatch::Types::CursorPageTCustomizedSymbolsOutFullStocks</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get list of available symbols
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.stocks.get_symbols
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**size:** `Integer` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**mode:** `String` — The mode of the response.
    
</dd>
</dl>

<dl>
<dd>

**type:** `String` — Type of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**country:** `String` — Country of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Stocks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/lib/tradewatch/stocks/client.rb">get_insights</a>() -> Tradewatch::Types::CursorPageTCustomizedNewsOut</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get recent stocks insights.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.stocks.get_insights
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**cursor:** `String` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**size:** `Integer` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Stocks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/lib/tradewatch/stocks/client.rb">stock_get_countries</a>() -> Tradewatch::Types::CountriesList</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get list of available countries
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.stocks.stock_get_countries
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `Tradewatch::Stocks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/lib/tradewatch/stocks/client.rb">get_markets</a>() -> Internal::Types::Array[Tradewatch::Types::MarketResponse]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get details about the markets available in this API.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.stocks.get_markets(mic: "XNYS")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**mic:** `String` — Optional list of comma separated MIC codes for which market to show data for. All market will be included if MIC code is not specified.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Stocks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/lib/tradewatch/stocks/client.rb">get_market_status</a>() -> Internal::Types::Array[Tradewatch::Types::MarketStatusResponse]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the current status (open or closed) of a market. It takes holidays and half-days into account but does not factor in circuit breakers or halts.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.stocks.get_market_status(mic: "XNYS")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**mic:** `String` — Optional list of comma separated MIC codes for which market to show data for. All market will be included if MIC code is not specified.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Stocks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/lib/tradewatch/stocks/client.rb">get_trading_hours</a>() -> Internal::Types::Array[Tradewatch::Types::TradingHoursResponse]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get trading hours. It takes half-days into account.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.stocks.get_trading_hours(
  mic: "XNAS",
  start: "2025-01-01",
  end_: "2025-01-31"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**mic:** `String` — Optional list of comma separated MIC codes for which market to show data for. All market will be included if MIC code is not specified.
    
</dd>
</dl>

<dl>
<dd>

**start:** `String` — Show holidays starting at this date.
    
</dd>
</dl>

<dl>
<dd>

**end_:** `String` — Show holidays until this date.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Stocks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/lib/tradewatch/stocks/client.rb">get_market_holidays</a>() -> Internal::Types::Array[Tradewatch::Types::MarketHolidayResponse]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get market holidays. It takes half-days into account.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.stocks.get_market_holidays(
  mic: "XNYS",
  start: "2026-02-20",
  end_: "2026-02-27"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**mic:** `String` — Specify comma separated list of MIC codes for which market to show data for.
    
</dd>
</dl>

<dl>
<dd>

**start:** `String` — Show holidays starting at this date.
    
</dd>
</dl>

<dl>
<dd>

**end_:** `String` — Show holidays until this date.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Stocks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/lib/tradewatch/stocks/client.rb">get_stock_data</a>(symbol) -> Tradewatch::Types::StockDataFlatResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.stocks.get_stock_data(symbol: "AAPL")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Stocks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/lib/tradewatch/stocks/client.rb">get_historical_ohlc</a>(symbol) -> Tradewatch::Types::HistoricalOhlcResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get historical OHLC candles for a symbol in a selected resolution and time range.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.stocks.get_historical_ohlc(
  symbol: "AAPL",
  resolution: "86400",
  start: 1797206400,
  end_: 1797552000
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**resolution:** `Tradewatch::Types::HistoricalDataResolution` — Resolution in seconds.
    
</dd>
</dl>

<dl>
<dd>

**start:** `Integer` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end_:** `Integer` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Stocks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/lib/tradewatch/stocks/client.rb">get_historical_ticks</a>(symbol) -> Tradewatch::Types::CursorPageTCustomizedHistoricalRawTick</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get raw historical ticks for a symbol in a selected time range using cursor pagination.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.stocks.get_historical_ticks(
  symbol: "AAPL",
  start: 1797345000,
  end_: 1797345060
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**start:** `Integer` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end_:** `Integer` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — The number of ticks per page.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Stocks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## commodities
<details><summary><code>client.commodities.<a href="/lib/tradewatch/commodities/client.rb">get_quotes</a>() -> Tradewatch::Types::LastQuotes</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbols.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.commodities.get_quotes(
  symbols: "GOLD,BRENT",
  precision: 2
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbols:** `String` — Comma separated list of symbols.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Integer` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Commodities::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.commodities.<a href="/lib/tradewatch/commodities/client.rb">get_quote</a>() -> Tradewatch::Types::LastQuote</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbol.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.commodities.get_quote(
  symbol: "GOLD",
  precision: 2
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` — The symbol to get the quote for.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Integer` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Commodities::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.commodities.<a href="/lib/tradewatch/commodities/client.rb">get_symbols</a>() -> Tradewatch::Types::CursorPageTCustomizedSymbolsOutFull</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get list of available symbols
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.commodities.get_symbols
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**size:** `Integer` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**mode:** `String` — The mode of the response.
    
</dd>
</dl>

<dl>
<dd>

**type:** `String` — Type of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**country:** `String` — Country of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Commodities::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.commodities.<a href="/lib/tradewatch/commodities/client.rb">get_insights</a>() -> Tradewatch::Types::CursorPageTCustomizedNewsOut</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get recent commodities insights.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.commodities.get_insights
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**cursor:** `String` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**size:** `Integer` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Commodities::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.commodities.<a href="/lib/tradewatch/commodities/client.rb">get_types</a>() -> Tradewatch::Types::CommodityTypesList</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get list of available commodity types
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.commodities.get_types
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `Tradewatch::Commodities::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.commodities.<a href="/lib/tradewatch/commodities/client.rb">get_historical_ohlc</a>(symbol) -> Tradewatch::Types::HistoricalOhlcResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get historical OHLC candles for a symbol in a selected resolution and time range.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.commodities.get_historical_ohlc(
  symbol: "GOLD",
  resolution: "86400",
  start: 1797206400,
  end_: 1797552000
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**resolution:** `Tradewatch::Types::HistoricalDataResolution` — Resolution in seconds.
    
</dd>
</dl>

<dl>
<dd>

**start:** `Integer` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end_:** `Integer` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Commodities::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.commodities.<a href="/lib/tradewatch/commodities/client.rb">get_historical_ticks</a>(symbol) -> Tradewatch::Types::CursorPageTCustomizedHistoricalRawTick</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get raw historical ticks for a symbol in a selected time range using cursor pagination.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.commodities.get_historical_ticks(
  symbol: "GOLD",
  start: 1797345000,
  end_: 1797345060
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**start:** `Integer` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end_:** `Integer` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — The number of ticks per page.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Tradewatch::Commodities::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>
