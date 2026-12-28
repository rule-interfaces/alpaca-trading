public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CanceledOrderResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var status: Int64?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, status: Int64? = nil) {
            self.id = id
            self.status = status
        }
    }
}
