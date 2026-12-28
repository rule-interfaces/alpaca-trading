public import JSON
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchVASPsResponse: Hashable, Sendable, JSON.Coded {
        public var vasps: [Alpaca.Trading.VASP]
        public var page: Int64?
        public var pages: Int64?
        public var total: Int64?

        public init(vasps: [Alpaca.Trading.VASP], page: Int64? = nil, pages: Int64? = nil, total: Int64? = nil) {
            self.vasps = vasps
            self.page = page
            self.pages = pages
            self.total = total
        }
    }
}
