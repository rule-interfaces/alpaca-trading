public import JSON
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLocateQuotesResponse: Hashable, Sendable, JSON.Coded {
        public var quotes: [Alpaca.Trading.LocateQuote]
        public var errors: [Alpaca.Trading.LocateQuoteError]?

        public init(quotes: [Alpaca.Trading.LocateQuote], errors: [Alpaca.Trading.LocateQuoteError]? = nil) {
            self.quotes = quotes
            self.errors = errors
        }
    }
}
