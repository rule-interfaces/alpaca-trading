public import JSON
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClockResponse: Hashable, Sendable, JSON.Coded {
        public var clocks: [Alpaca.Trading.Clock]

        public init(clocks: [Alpaca.Trading.Clock]) {
            self.clocks = clocks
        }
    }
}
