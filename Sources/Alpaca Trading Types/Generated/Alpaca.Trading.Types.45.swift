public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CalendarDay: Hashable, Sendable, JSON.Coded {
        public var coreEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var coreStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var lunchEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lunchStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var overnightEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var overnightStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var postEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var postStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var preEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var preStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var settlementDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            coreEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            coreStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            lunchEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lunchStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            overnightEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            overnightStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            postEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            postStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            preEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            preStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            settlementDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.coreEnd = coreEnd
            self.coreStart = coreStart
            self.date = date
            self.lunchEnd = lunchEnd
            self.lunchStart = lunchStart
            self.overnightEnd = overnightEnd
            self.overnightStart = overnightStart
            self.postEnd = postEnd
            self.postStart = postStart
            self.preEnd = preEnd
            self.preStart = preStart
            self.settlementDate = settlementDate
        }
    }
}
