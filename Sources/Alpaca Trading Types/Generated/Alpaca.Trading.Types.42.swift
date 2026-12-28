public import JSON
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClosePositionError: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var available: String?
        public var existingQty: String?
        public var heldForOptions: String?
        public var heldForOrders: String?
        public var symbol: String?
        @Rest
        public var additional: [String: String]

        public init(
            code: Int64,
            message: String,
            available: String? = nil,
            existingQty: String? = nil,
            heldForOptions: String? = nil,
            heldForOrders: String? = nil,
            symbol: String? = nil,
            additional: [String: String] = [:]
        ) {
            self.code = code
            self.message = message
            self.available = available
            self.existingQty = existingQty
            self.heldForOptions = heldForOptions
            self.heldForOrders = heldForOrders
            self.symbol = symbol
            self.additional = additional
        }
    }
}
