public import JSON
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptionContractsResponse: Hashable, Sendable, JSON.Coded {
        public var optionContracts: [Alpaca.Trading.OptionContract]
        public var nextPageToken: String?

        public init(optionContracts: [Alpaca.Trading.OptionContract], nextPageToken: String? = nil) {
            self.optionContracts = optionContracts
            self.nextPageToken = nextPageToken
        }
    }
}
