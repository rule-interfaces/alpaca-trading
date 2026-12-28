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
    public struct Order: Hashable, Sendable, JSON.Coded {
        public var timeInForce: Alpaca.Trading.Order.TimeInForce
        public var type: Alpaca.Trading.Order.TypeValue
        public var assetClass: Alpaca.Trading.Order.AssetClass?
        public var assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var clientOrderId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var eventOutcome: Alpaca.Trading.Order.EventOutcome?
        public var expiredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var extendedHours: Bool?
        public var failedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filledAvgPrice: String?
        public var filledQty: String?
        public var groupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var groupRole: Alpaca.Trading.Order.GroupRole?
        public var hwm: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var legs: [Alpaca.Trading.OrderLeg]?
        public var limitPrice: String?
        public var notional: String?
        public var orderClass: Alpaca.Trading.Order.OrderClass?
        public var orderType: String?
        public var positionIntent: Alpaca.Trading.Order.PositionIntent?
        public var qty: String?
        public var ratioQty: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var replacedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var replacedBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var replaces: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var side: Alpaca.Trading.Order.Side?
        public var status: Alpaca.Trading.Order.Status?
        public var stopPrice: String?
        public var submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var symbol: String?
        public var trailPercent: String?
        public var trailPrice: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            timeInForce: Alpaca.Trading.Order.TimeInForce,
            type: Alpaca.Trading.Order.TypeValue,
            assetClass: Alpaca.Trading.Order.AssetClass? = nil,
            assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            clientOrderId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eventOutcome: Alpaca.Trading.Order.EventOutcome? = nil,
            expiredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            extendedHours: Bool? = nil,
            failedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filledAvgPrice: String? = nil,
            filledQty: String? = nil,
            groupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            groupRole: Alpaca.Trading.Order.GroupRole? = nil,
            hwm: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            legs: [Alpaca.Trading.OrderLeg]? = nil,
            limitPrice: String? = nil,
            notional: String? = nil,
            orderClass: Alpaca.Trading.Order.OrderClass? = nil,
            orderType: String? = nil,
            positionIntent: Alpaca.Trading.Order.PositionIntent? = nil,
            qty: String? = nil,
            ratioQty: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            replacedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            replacedBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            replaces: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            side: Alpaca.Trading.Order.Side? = nil,
            status: Alpaca.Trading.Order.Status? = nil,
            stopPrice: String? = nil,
            submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            symbol: String? = nil,
            trailPercent: String? = nil,
            trailPrice: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.timeInForce = timeInForce
            self.type = type
            self.assetClass = assetClass
            self.assetId = assetId
            self.canceledAt = canceledAt
            self.clientOrderId = clientOrderId
            self.createdAt = createdAt
            self.eventOutcome = eventOutcome
            self.expiredAt = expiredAt
            self.expiresAt = expiresAt
            self.extendedHours = extendedHours
            self.failedAt = failedAt
            self.filledAt = filledAt
            self.filledAvgPrice = filledAvgPrice
            self.filledQty = filledQty
            self.groupId = groupId
            self.groupRole = groupRole
            self.hwm = hwm
            self.id = id
            self.legs = legs
            self.limitPrice = limitPrice
            self.notional = notional
            self.orderClass = orderClass
            self.orderType = orderType
            self.positionIntent = positionIntent
            self.qty = qty
            self.ratioQty = ratioQty
            self.replacedAt = replacedAt
            self.replacedBy = replacedBy
            self.replaces = replaces
            self.side = side
            self.status = status
            self.stopPrice = stopPrice
            self.submittedAt = submittedAt
            self.symbol = symbol
            self.trailPercent = trailPercent
            self.trailPrice = trailPrice
            self.updatedAt = updatedAt
        }
    }
}

extension Alpaca.Trading.Order.AssetClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us_equity": .usEquity
            case "us_option": .usOption
            case "crypto": .crypto
            case "crypto_perp": .cryptoPerp
            case "treasury": .treasury
            case "event_contract": .eventContract
            case "corporate": .corporate
            case "global_equity": .globalEquity
            case "us_index": .usIndex
            case "us_equity_chain": .usEquityChain
            case "ipo": .ipo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usEquity: "us_equity"
        case .usOption: "us_option"
        case .crypto: "crypto"
        case .cryptoPerp: "crypto_perp"
        case .treasury: "treasury"
        case .eventContract: "event_contract"
        case .corporate: "corporate"
        case .globalEquity: "global_equity"
        case .usIndex: "us_index"
        case .usEquityChain: "us_equity_chain"
        case .ipo: "ipo"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Order.EventOutcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "yes": .yes
            case "no": .no
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .yes: "yes"
        case .no: "no"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Order.GroupRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "entry": .entry
            case "take_profit": .takeProfit
            case "stop_loss": .stopLoss
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .entry: "entry"
        case .takeProfit: "take_profit"
        case .stopLoss: "stop_loss"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Order.OrderClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simple": .simple
            case "bracket": .bracket
            case "oco": .oco
            case "oto": .oto
            case "mleg": .mleg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simple: "simple"
        case .bracket: "bracket"
        case .oco: "oco"
        case .oto: "oto"
        case .mleg: "mleg"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Order.PositionIntent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "buy_to_open": .buyToOpen
            case "buy_to_close": .buyToClose
            case "sell_to_open": .sellToOpen
            case "sell_to_close": .sellToClose
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buyToOpen: "buy_to_open"
        case .buyToClose: "buy_to_close"
        case .sellToOpen: "sell_to_open"
        case .sellToClose: "sell_to_close"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Order.Side {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "buy": .buy
            case "sell": .sell
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buy: "buy"
        case .sell: "sell"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Order.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new": .new
            case "partially_filled": .partiallyFilled
            case "filled": .filled
            case "done_for_day": .doneForDay
            case "canceled": .canceled
            case "expired": .expired
            case "replaced": .replaced
            case "pending_cancel": .pendingCancel
            case "pending_replace": .pendingReplace
            case "accepted": .accepted
            case "pending_new": .pendingNew
            case "accepted_for_bidding": .acceptedForBidding
            case "pending_review": .pendingReview
            case "stopped": .stopped
            case "rejected": .rejected
            case "suspended": .suspended
            case "calculated": .calculated
            case "held": .held
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "new"
        case .partiallyFilled: "partially_filled"
        case .filled: "filled"
        case .doneForDay: "done_for_day"
        case .canceled: "canceled"
        case .expired: "expired"
        case .replaced: "replaced"
        case .pendingCancel: "pending_cancel"
        case .pendingReplace: "pending_replace"
        case .accepted: "accepted"
        case .pendingNew: "pending_new"
        case .acceptedForBidding: "accepted_for_bidding"
        case .pendingReview: "pending_review"
        case .stopped: "stopped"
        case .rejected: "rejected"
        case .suspended: "suspended"
        case .calculated: "calculated"
        case .held: "held"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Order.TimeInForce {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "gtc": .gtc
            case "opg": .opg
            case "cls": .cls
            case "ioc": .ioc
            case "fok": .fok
            case "gtd": .gtd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "day"
        case .gtc: "gtc"
        case .opg: "opg"
        case .cls: "cls"
        case .ioc: "ioc"
        case .fok: "fok"
        case .gtd: "gtd"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Order.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "market": .market
            case "limit": .limit
            case "stop": .stop
            case "stop_limit": .stopLimit
            case "trailing_stop": .trailingStop
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .market: "market"
        case .limit: "limit"
        case .stop: "stop"
        case .stopLimit: "stop_limit"
        case .trailingStop: "trailing_stop"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Order {
    public enum AssetClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usEquity
        case usOption
        case crypto
        case cryptoPerp
        case treasury
        case eventContract
        case corporate
        case globalEquity
        case usIndex
        case usEquityChain
        case ipo
        case other(String)
    }
}

extension Alpaca.Trading.Order {
    public enum EventOutcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yes
        case no
        case other(String)
    }
}

extension Alpaca.Trading.Order {
    public enum GroupRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case entry
        case takeProfit
        case stopLoss
        case other(String)
    }
}

extension Alpaca.Trading.Order {
    public enum OrderClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simple
        case bracket
        case oco
        case oto
        case mleg
        case other(String)
    }
}

extension Alpaca.Trading.Order {
    public enum PositionIntent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyToOpen
        case buyToClose
        case sellToOpen
        case sellToClose
        case other(String)
    }
}

extension Alpaca.Trading.Order {
    public enum Side: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buy
        case sell
        case other(String)
    }
}

extension Alpaca.Trading.Order {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case partiallyFilled
        case filled
        case doneForDay
        case canceled
        case expired
        case replaced
        case pendingCancel
        case pendingReplace
        case accepted
        case pendingNew
        case acceptedForBidding
        case pendingReview
        case stopped
        case rejected
        case suspended
        case calculated
        case held
        case other(String)
    }
}

extension Alpaca.Trading.Order {
    public enum TimeInForce: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case gtc
        case opg
        case cls
        case ioc
        case fok
        case gtd
        case other(String)
    }
}

extension Alpaca.Trading.Order {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case market
        case limit
        case stop
        case stopLimit
        case trailingStop
        case other(String)
    }
}
