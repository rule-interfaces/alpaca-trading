public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegacyCalendarDay: Hashable, Sendable, JSON.Coded {
        public var close: String
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var open: String
        public var sessionClose: String
        public var sessionOpen: String
        public var settlementDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>

        public init(
            close: String,
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            open: String,
            sessionClose: String,
            sessionOpen: String,
            settlementDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        ) {
            self.close = close
            self.date = date
            self.open = open
            self.sessionClose = sessionClose
            self.sessionOpen = sessionOpen
            self.settlementDate = settlementDate
        }
    }
}
