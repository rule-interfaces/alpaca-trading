public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CryptoWallet: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var chain: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(address: String? = nil, chain: String? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.address = address
            self.chain = chain
            self.createdAt = createdAt
        }
    }
}
