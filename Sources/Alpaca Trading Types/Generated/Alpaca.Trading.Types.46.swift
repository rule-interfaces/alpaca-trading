public import JSON
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketDetail: Hashable, Sendable, JSON.Coded {
        public var acronym: String
        public var name: String
        public var timezone: String
        public var bic: String?
        public var mic: String?

        public init(acronym: String, name: String, timezone: String, bic: String? = nil, mic: String? = nil) {
            self.acronym = acronym
            self.name = name
            self.timezone = timezone
            self.bic = bic
            self.mic = mic
        }
    }
}
