public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocateQuote: Hashable, Sendable, JSON.Coded {
        public var availableQty: Int64
        public var quotedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var symbol: String
        public var price: String?

        public init(availableQty: Int64, quotedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, symbol: String, price: String? = nil) {
            self.availableQty = availableQty
            self.quotedAt = quotedAt
            self.symbol = symbol
            self.price = price
        }
    }
}
