public import JSON
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLocatesResponse: Hashable, Sendable, JSON.Coded {
        public var locates: [Alpaca.Trading.Locate]
        public var nextPageToken: String?

        public init(locates: [Alpaca.Trading.Locate], nextPageToken: String? = nil) {
            self.locates = locates
            self.nextPageToken = nextPageToken
        }
    }
}
