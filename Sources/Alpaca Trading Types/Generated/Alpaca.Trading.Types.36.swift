public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityEventAsset: Hashable, Sendable, JSON.Coded {
        public var cusip: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isin: String?
        public var symbol: String?

        public init(cusip: String? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, isin: String? = nil, symbol: String? = nil) {
            self.cusip = cusip
            self.id = id
            self.isin = isin
            self.symbol = symbol
        }
    }
}
