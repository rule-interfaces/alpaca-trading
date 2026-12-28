public import JSON
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CalendarResponse: Hashable, Sendable, JSON.Coded {
        public var calendar: [Alpaca.Trading.CalendarDay]
        public var market: Alpaca.Trading.MarketDetail

        public init(calendar: [Alpaca.Trading.CalendarDay], market: Alpaca.Trading.MarketDetail) {
            self.calendar = calendar
            self.market = market
        }
    }
}
