public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegacyClock: Hashable, Sendable, JSON.Coded {
        public var isOpen: Bool
        public var nextClose: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var nextOpen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            isOpen: Bool,
            nextClose: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            nextOpen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.isOpen = isOpen
            self.nextClose = nextClose
            self.nextOpen = nextOpen
            self.timestamp = timestamp
        }
    }
}
