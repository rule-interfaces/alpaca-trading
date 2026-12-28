public import Coder
public import Decimal
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityEvent: Hashable, Sendable, JSON.Coded {
        public var activityType: String
        public var at: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var currency: String
        public var eventId: String
        public var executedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var refId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var settleDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var status: String
        public var details: Alpaca.Trading.ActivityEvent.Details
        public var activitySubtype: String?
        public var asset: Alpaca.Trading.ActivityEventAsset?
        public var netAmount: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var previousId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var price: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var qty: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var swapFeeBps: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var swapRate: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            activityType: String,
            at: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            currency: String,
            eventId: String,
            executedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            refId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            settleDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            status: String,
            details: Alpaca.Trading.ActivityEvent.Details,
            activitySubtype: String? = nil,
            asset: Alpaca.Trading.ActivityEventAsset? = nil,
            netAmount: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            previousId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            price: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            qty: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            swapFeeBps: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            swapRate: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.activityType = activityType
            self.at = at
            self.currency = currency
            self.eventId = eventId
            self.executedAt = executedAt
            self.refId = refId
            self.settleDate = settleDate
            self.status = status
            self.details = details
            self.activitySubtype = activitySubtype
            self.asset = asset
            self.netAmount = netAmount
            self.previousId = previousId
            self.price = price
            self.qty = qty
            self.swapFeeBps = swapFeeBps
            self.swapRate = swapRate
        }
    }
}

extension Alpaca.Trading.ActivityEvent.Details {
    public static var coder: Alpaca.Trading.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Alpaca.Trading.has(json, ["order_id", "side", "symbol", "asset_id", "leaves_qty", "cum_qty", "order_status", "execution_type"]) {
                    return .activityTradeDetail(try Alpaca.Trading.ActivityTradeDetail.coder.parse(json: json))
                }
                if json.isObject && Alpaca.Trading.has(json, ["system_date"]) { return .activityNonTradeDetail(try Alpaca.Trading.ActivityNonTradeDetail.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .activityTradeDetail(let value): try Alpaca.Trading.ActivityTradeDetail.coder.json(value)
                case .activityNonTradeDetail(let value): try Alpaca.Trading.ActivityNonTradeDetail.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Alpaca.Trading.ActivityEvent {
    public enum Details: Hashable, Sendable, JSON.Coded {
        indirect case activityTradeDetail(Alpaca.Trading.ActivityTradeDetail)
        indirect case activityNonTradeDetail(Alpaca.Trading.ActivityNonTradeDetail)
        case other(JSON)
    }
}
