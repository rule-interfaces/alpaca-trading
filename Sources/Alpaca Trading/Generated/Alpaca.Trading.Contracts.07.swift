public import Alpaca_Trading_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562

extension AlpacaTradingContracts.API.V2.Account {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activities: Activities.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery
            ) async throws(Alpaca.Trading.Failure) -> [AlpacaTradingContracts.API.V2.Account.Activities.Reply.ListQuery]
            func list(
                activityType: String,
                _ query: AlpacaTradingContracts.API.V2.Account.Activities.Request.ListActivityTypeQuery
            ) async throws(Alpaca.Trading.Failure) -> [AlpacaTradingContracts.API.V2.Account.Activities.Reply.ListActivityType]
        }
    }
}

extension AlpacaTradingContracts.API.V2.Account.Activities: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Account.Activities.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/account/activities"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery.self)
    }
}

extension AlpacaTradingContracts.API.V2.Account.Activities.ListActivityType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/account/activities"
        \.activityType
        HTTP.Query.form(AlpacaTradingContracts.API.V2.Account.Activities.Request.ListActivityTypeQuery.self)
    }
}

extension AlpacaTradingContracts.API.V2.Account.Activities {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.Account.Activities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var activityTypes: Alpaca.Trading.Joined<AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery.ActivityTypes>?
        public var category: AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery.Category?
        public var orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var direction: AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery.Direction?
        public var pageSize: Int64?
        public var pageToken: String?

        public init(
            activityTypes: Alpaca.Trading.Joined<AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery.ActivityTypes>? = nil,
            category: AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery.Category? = nil,
            orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            direction: AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery.Direction? = nil,
            pageSize: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.activityTypes = activityTypes
            self.category = category
            self.orderId = orderId
            self.date = date
            self.until = until
            self.after = after
            self.direction = direction
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension AlpacaTradingContracts.API.V2.Account.Activities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListActivityTypeQuery: Hashable, Sendable, Form.Coded {
        public var orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var direction: AlpacaTradingContracts.API.V2.Account.Activities.Request.ListActivityTypeQuery.Direction?
        public var pageSize: Int64?
        public var pageToken: String?

        public init(
            orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            direction: AlpacaTradingContracts.API.V2.Account.Activities.Request.ListActivityTypeQuery.Direction? = nil,
            pageSize: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.orderId = orderId
            self.date = date
            self.until = until
            self.after = after
            self.direction = direction
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension AlpacaTradingContracts.API.V2.Account.Activities {
    public enum Reply {}
}

extension AlpacaTradingContracts.API.V2.Account.Activities.Reply {
    public enum ListQuery: Hashable, Sendable, JSON.Coded {
        indirect case tradingActivity(Alpaca.Trading.TradingActivity)
        indirect case nonTradeActivity(Alpaca.Trading.NonTradeActivity)
        case other(JSON)
    }
}

extension AlpacaTradingContracts.API.V2.Account.Activities.Reply {
    public enum ListActivityType: Hashable, Sendable, JSON.Coded {
        indirect case tradingActivity(Alpaca.Trading.TradingActivity)
        indirect case nonTradeActivity(Alpaca.Trading.NonTradeActivity)
        case other(JSON)
    }
}

extension AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery.ActivityTypes {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery.Category {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery {
    public enum ActivityTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case acatc = "ACATC"
        case acats = "ACATS"
        case alloc = "ALLOC"
        case cfee = "CFEE"
        case cgd = "CGD"
        case cil = "CIL"
        case csd = "CSD"
        case csr = "CSR"
        case csw = "CSW"
        case div = "DIV"
        case divcgl = "DIVCGL"
        case divcgs = "DIVCGS"
        case divfee = "DIVFEE"
        case divft = "DIVFT"
        case divnra = "DIVNRA"
        case divroc = "DIVROC"
        case divtw = "DIVTW"
        case divtxex = "DIVTXEX"
        case divwh = "DIVWH"
        case dvf = "DVF"
        case ecexp = "ECEXP"
        case extrd = "EXTRD"
        case fee = "FEE"
        case fimat = "FIMAT"
        case fxcnv = "FXCNV"
        case fxtrd = "FXTRD"
        case int = "INT"
        case intnra = "INTNRA"
        case inttw = "INTTW"
        case invpnl = "INVPNL"
        case jnl = "JNL"
        case jnlc = "JNLC"
        case jnls = "JNLS"
        case ma = "MA"
        case mem = "MEM"
        case nc = "NC"
        case oct = "OCT"
        case opasn = "OPASN"
        case opca = "OPCA"
        case opcsh = "OPCSH"
        case opexc = "OPEXC"
        case opexp = "OPEXP"
        case optrd = "OPTRD"
        case ptc = "PTC"
        case ptr = "PTR"
        case reo = "REO"
        case reorg = "REORG"
        case sc = "SC"
        case spin = "SPIN"
        case split = "SPLIT"
        case sub = "SUB"
        case swp = "SWP"
        case trd = "TRD"
        case vof = "VOF"
        case wh = "WH"
        case fopt = "FOPT"
        case fill = "FILL"
        case misc = "MISC"
        case trans = "TRANS"
    }
}

extension AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tradeActivity = "trade_activity"
        case nonTradeActivity = "non_trade_activity"
    }
}

extension AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension AlpacaTradingContracts.API.V2.Account.Activities.Reply.ListQuery {
    public static var coder: Alpaca.Trading.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Alpaca.Trading.has(json, ["id", "activity_type", "order_id", "cum_qty", "leaves_qty"]) {
                    return .tradingActivity(try Alpaca.Trading.TradingActivity.coder.parse(json: json))
                }
                if json.isObject && Alpaca.Trading.has(json, ["id", "activity_type"]) { return .nonTradeActivity(try Alpaca.Trading.NonTradeActivity.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .tradingActivity(let value): try Alpaca.Trading.TradingActivity.coder.json(value)
                case .nonTradeActivity(let value): try Alpaca.Trading.NonTradeActivity.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension AlpacaTradingContracts.API.V2.Account.Activities.Request.ListActivityTypeQuery.Direction {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Account.Activities.Request.ListActivityTypeQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension AlpacaTradingContracts.API.V2.Account.Activities.Reply.ListActivityType {
    public static var coder: Alpaca.Trading.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Alpaca.Trading.has(json, ["id", "activity_type", "order_id", "cum_qty", "leaves_qty"]) {
                    return .tradingActivity(try Alpaca.Trading.TradingActivity.coder.parse(json: json))
                }
                if json.isObject && Alpaca.Trading.has(json, ["id", "activity_type"]) { return .nonTradeActivity(try Alpaca.Trading.NonTradeActivity.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .tradingActivity(let value): try Alpaca.Trading.TradingActivity.coder.json(value)
                case .nonTradeActivity(let value): try Alpaca.Trading.NonTradeActivity.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
