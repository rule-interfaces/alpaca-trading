public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TradingActivity: Hashable, Sendable, JSON.Coded {
        public var activityType: Alpaca.Trading.TradingActivity.ActivityType
        public var cumQty: String
        public var id: String
        public var leavesQty: String
        public var orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var orderStatus: Alpaca.Trading.TradingActivity.OrderStatus?
        public var price: String?
        public var qty: String?
        public var side: Alpaca.Trading.TradingActivity.Side?
        public var symbol: String?
        public var transactionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: Alpaca.Trading.TradingActivity.TypeValue?

        public init(
            activityType: Alpaca.Trading.TradingActivity.ActivityType,
            cumQty: String,
            id: String,
            leavesQty: String,
            orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            orderStatus: Alpaca.Trading.TradingActivity.OrderStatus? = nil,
            price: String? = nil,
            qty: String? = nil,
            side: Alpaca.Trading.TradingActivity.Side? = nil,
            symbol: String? = nil,
            transactionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            type: Alpaca.Trading.TradingActivity.TypeValue? = nil
        ) {
            self.activityType = activityType
            self.cumQty = cumQty
            self.id = id
            self.leavesQty = leavesQty
            self.orderId = orderId
            self.orderStatus = orderStatus
            self.price = price
            self.qty = qty
            self.side = side
            self.symbol = symbol
            self.transactionTime = transactionTime
            self.type = type
        }
    }
}

extension Alpaca.Trading.TradingActivity.ActivityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FILL": .fill
            case "ACATC": .acatc
            case "ACATS": .acats
            case "ALLOC": .alloc
            case "CFEE": .cfee
            case "CGD": .cgd
            case "CIL": .cil
            case "CORR": .corr
            case "CSD": .csd
            case "CSR": .csr
            case "CSW": .csw
            case "DIV": .div
            case "DIVCGL": .divcgl
            case "DIVCGS": .divcgs
            case "DIVFEE": .divfee
            case "DIVFT": .divft
            case "DIVNRA": .divnra
            case "DIVROC": .divroc
            case "DIVTW": .divtw
            case "DIVTXEX": .divtxex
            case "DIVWH": .divwh
            case "DTCS": .dtcs
            case "DVF": .dvf
            case "ECEXP": .ecexp
            case "EXTRD": .extrd
            case "FEE": .fee
            case "FIMAT": .fimat
            case "FXCNV": .fxcnv
            case "FXTRD": .fxtrd
            case "INT": .int
            case "INTNRA": .intnra
            case "INTTW": .inttw
            case "INVPNL": .invpnl
            case "JNL": .jnl
            case "JNLC": .jnlc
            case "JNLS": .jnls
            case "MA": .ma
            case "MEM": .mem
            case "NC": .nc
            case "OPASN": .opasn
            case "OPCA": .opca
            case "OPCSH": .opcsh
            case "OPEXC": .opexc
            case "OPEXP": .opexp
            case "OPTRD": .optrd
            case "PTC": .ptc
            case "PTR": .ptr
            case "REO": .reo
            case "REORG": .reorg
            case "SC": .sc
            case "SEG": .seg
            case "SPIN": .spin
            case "SPLIT": .split
            case "SSO": .sso
            case "SSP": .ssp
            case "SUB": .sub
            case "VOF": .vof
            case "WH": .wh
            case "FOPT": .fopt
            case "OCT": .oct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fill: "FILL"
        case .acatc: "ACATC"
        case .acats: "ACATS"
        case .alloc: "ALLOC"
        case .cfee: "CFEE"
        case .cgd: "CGD"
        case .cil: "CIL"
        case .corr: "CORR"
        case .csd: "CSD"
        case .csr: "CSR"
        case .csw: "CSW"
        case .div: "DIV"
        case .divcgl: "DIVCGL"
        case .divcgs: "DIVCGS"
        case .divfee: "DIVFEE"
        case .divft: "DIVFT"
        case .divnra: "DIVNRA"
        case .divroc: "DIVROC"
        case .divtw: "DIVTW"
        case .divtxex: "DIVTXEX"
        case .divwh: "DIVWH"
        case .dtcs: "DTCS"
        case .dvf: "DVF"
        case .ecexp: "ECEXP"
        case .extrd: "EXTRD"
        case .fee: "FEE"
        case .fimat: "FIMAT"
        case .fxcnv: "FXCNV"
        case .fxtrd: "FXTRD"
        case .int: "INT"
        case .intnra: "INTNRA"
        case .inttw: "INTTW"
        case .invpnl: "INVPNL"
        case .jnl: "JNL"
        case .jnlc: "JNLC"
        case .jnls: "JNLS"
        case .ma: "MA"
        case .mem: "MEM"
        case .nc: "NC"
        case .opasn: "OPASN"
        case .opca: "OPCA"
        case .opcsh: "OPCSH"
        case .opexc: "OPEXC"
        case .opexp: "OPEXP"
        case .optrd: "OPTRD"
        case .ptc: "PTC"
        case .ptr: "PTR"
        case .reo: "REO"
        case .reorg: "REORG"
        case .sc: "SC"
        case .seg: "SEG"
        case .spin: "SPIN"
        case .split: "SPLIT"
        case .sso: "SSO"
        case .ssp: "SSP"
        case .sub: "SUB"
        case .vof: "VOF"
        case .wh: "WH"
        case .fopt: "FOPT"
        case .oct: "OCT"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.TradingActivity.OrderStatus {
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

extension Alpaca.Trading.TradingActivity.Side {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "buy": .buy
            case "sell": .sell
            case "sell_short": .sellShort
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buy: "buy"
        case .sell: "sell"
        case .sellShort: "sell_short"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.TradingActivity.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fill": .fill
            case "partial_fill": .partialFill
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fill: "fill"
        case .partialFill: "partial_fill"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.TradingActivity {
    public enum ActivityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fill
        case acatc
        case acats
        case alloc
        case cfee
        case cgd
        case cil
        case corr
        case csd
        case csr
        case csw
        case div
        case divcgl
        case divcgs
        case divfee
        case divft
        case divnra
        case divroc
        case divtw
        case divtxex
        case divwh
        case dtcs
        case dvf
        case ecexp
        case extrd
        case fee
        case fimat
        case fxcnv
        case fxtrd
        case int
        case intnra
        case inttw
        case invpnl
        case jnl
        case jnlc
        case jnls
        case ma
        case mem
        case nc
        case opasn
        case opca
        case opcsh
        case opexc
        case opexp
        case optrd
        case ptc
        case ptr
        case reo
        case reorg
        case sc
        case seg
        case spin
        case split
        case sso
        case ssp
        case sub
        case vof
        case wh
        case fopt
        case oct
        case other(String)
    }
}

extension Alpaca.Trading.TradingActivity {
    public enum OrderStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Alpaca.Trading.TradingActivity {
    public enum Side: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buy
        case sell
        case sellShort
        case other(String)
    }
}

extension Alpaca.Trading.TradingActivity {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fill
        case partialFill
        case other(String)
    }
}
