public import Alpaca_Trading_Types
public import Coder
public import Decimal
public import Form
import Form_Decimal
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
import JSON_Decimal
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension AlpacaTradingContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AlpacaTradingContracts.API.V2.Orders.Request.ListQuery) async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.Order]
            func create(_ request: AlpacaTradingContracts.API.V2.Orders.Request.Create) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Order
            func delete() async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.CanceledOrderResponse]
            func get(orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: AlpacaTradingContracts.API.V2.Orders.Request.GetQuery) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Order
            func replace(orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: AlpacaTradingContracts.API.V2.Orders.Request.Replace) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Order
            func delete(orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Alpaca.Trading.Failure)
        }
    }
}

extension AlpacaTradingContracts.API.V2.Orders: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Orders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/orders"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.Orders.Request.ListQuery.self)
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/orders"
        HTTP.Body.json(AlpacaTradingContracts.API.V2.Orders.Request.Create.self)
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/orders"
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/orders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(AlpacaTradingContracts.API.V2.Orders.Request.GetQuery.self)
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/orders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(AlpacaTradingContracts.API.V2.Orders.Request.Replace.self)
    }
}

extension AlpacaTradingContracts.API.V2.Orders.DeleteOrderId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/orders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension AlpacaTradingContracts.API.V2.Orders {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: AlpacaTradingContracts.API.V2.Orders.Request.ListQuery.Status?
        public var limit: Int64?
        public var after: String?
        public var until: String?
        public var direction: AlpacaTradingContracts.API.V2.Orders.Request.ListQuery.Direction?
        public var nested: Bool?
        public var symbols: String?
        public var side: String?
        public var assetClass: [AlpacaTradingContracts.API.V2.Orders.Request.ListQuery.AssetClass]?
        public var beforeOrderId: String?
        public var afterOrderId: String?

        public init(
            status: AlpacaTradingContracts.API.V2.Orders.Request.ListQuery.Status? = nil,
            limit: Int64? = nil,
            after: String? = nil,
            until: String? = nil,
            direction: AlpacaTradingContracts.API.V2.Orders.Request.ListQuery.Direction? = nil,
            nested: Bool? = nil,
            symbols: String? = nil,
            side: String? = nil,
            assetClass: [AlpacaTradingContracts.API.V2.Orders.Request.ListQuery.AssetClass]? = nil,
            beforeOrderId: String? = nil,
            afterOrderId: String? = nil
        ) {
            self.status = status
            self.limit = limit
            self.after = after
            self.until = until
            self.direction = direction
            self.nested = nested
            self.symbols = symbols
            self.side = side
            self.assetClass = assetClass
            self.beforeOrderId = beforeOrderId
            self.afterOrderId = afterOrderId
        }
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var timeInForce: AlpacaTradingContracts.API.V2.Orders.Request.Create.TimeInForce
        public var type: AlpacaTradingContracts.API.V2.Orders.Request.Create.TypeValue
        public var advancedInstructions: Alpaca.Trading.AdvancedInstructions?
        public var clientOrderId: String?
        public var eventOutcome: AlpacaTradingContracts.API.V2.Orders.Request.Create.EventOutcome?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var extendedHours: Bool?
        public var legs: [Alpaca.Trading.MLegOrderLeg]?
        public var limitPrice: String?
        public var notional: String?
        public var orderClass: AlpacaTradingContracts.API.V2.Orders.Request.Create.OrderClass?
        public var positionIntent: AlpacaTradingContracts.API.V2.Orders.Request.Create.PositionIntent?
        public var qty: String?
        public var side: AlpacaTradingContracts.API.V2.Orders.Request.Create.Side?
        public var stopLoss: AlpacaTradingContracts.API.V2.Orders.Request.Create.StopLoss?
        public var stopPrice: String?
        public var symbol: String?
        public var takeProfit: AlpacaTradingContracts.API.V2.Orders.Request.Create.TakeProfit?
        public var trailPercent: String?
        public var trailPrice: String?

        public init(
            timeInForce: AlpacaTradingContracts.API.V2.Orders.Request.Create.TimeInForce,
            type: AlpacaTradingContracts.API.V2.Orders.Request.Create.TypeValue,
            advancedInstructions: Alpaca.Trading.AdvancedInstructions? = nil,
            clientOrderId: String? = nil,
            eventOutcome: AlpacaTradingContracts.API.V2.Orders.Request.Create.EventOutcome? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            extendedHours: Bool? = nil,
            legs: [Alpaca.Trading.MLegOrderLeg]? = nil,
            limitPrice: String? = nil,
            notional: String? = nil,
            orderClass: AlpacaTradingContracts.API.V2.Orders.Request.Create.OrderClass? = nil,
            positionIntent: AlpacaTradingContracts.API.V2.Orders.Request.Create.PositionIntent? = nil,
            qty: String? = nil,
            side: AlpacaTradingContracts.API.V2.Orders.Request.Create.Side? = nil,
            stopLoss: AlpacaTradingContracts.API.V2.Orders.Request.Create.StopLoss? = nil,
            stopPrice: String? = nil,
            symbol: String? = nil,
            takeProfit: AlpacaTradingContracts.API.V2.Orders.Request.Create.TakeProfit? = nil,
            trailPercent: String? = nil,
            trailPrice: String? = nil
        ) {
            self.timeInForce = timeInForce
            self.type = type
            self.advancedInstructions = advancedInstructions
            self.clientOrderId = clientOrderId
            self.eventOutcome = eventOutcome
            self.expiresAt = expiresAt
            self.extendedHours = extendedHours
            self.legs = legs
            self.limitPrice = limitPrice
            self.notional = notional
            self.orderClass = orderClass
            self.positionIntent = positionIntent
            self.qty = qty
            self.side = side
            self.stopLoss = stopLoss
            self.stopPrice = stopPrice
            self.symbol = symbol
            self.takeProfit = takeProfit
            self.trailPercent = trailPercent
            self.trailPrice = trailPrice
        }
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var nested: Bool?

        public init(nested: Bool? = nil) {
            self.nested = nested
        }
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var advancedInstructions: Alpaca.Trading.AdvancedInstructions?
        public var clientOrderId: String?
        public var limitPrice: String?
        public var notional: String?
        public var qty: String?
        public var stopPrice: String?
        public var timeInForce: AlpacaTradingContracts.API.V2.Orders.Request.Replace.TimeInForce?
        public var trail: String?

        public init(
            advancedInstructions: Alpaca.Trading.AdvancedInstructions? = nil,
            clientOrderId: String? = nil,
            limitPrice: String? = nil,
            notional: String? = nil,
            qty: String? = nil,
            stopPrice: String? = nil,
            timeInForce: AlpacaTradingContracts.API.V2.Orders.Request.Replace.TimeInForce? = nil,
            trail: String? = nil
        ) {
            self.advancedInstructions = advancedInstructions
            self.clientOrderId = clientOrderId
            self.limitPrice = limitPrice
            self.notional = notional
            self.qty = qty
            self.stopPrice = stopPrice
            self.timeInForce = timeInForce
            self.trail = trail
        }
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Orders.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Orders.Request.ListQuery.AssetClass {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Orders.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case closed
        case all
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Request.ListQuery {
    public enum AssetClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case usEquity = "us_equity"
        case usOption = "us_option"
        case crypto
        case cryptoPerp = "crypto_perp"
        case treasury
        case eventContract = "event_contract"
        case corporate
        case globalEquity = "global_equity"
        case usIndex = "us_index"
        case usEquityChain = "us_equity_chain"
        case ipo
        case all
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Request.Create.EventOutcome {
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

extension AlpacaTradingContracts.API.V2.Orders.Request.Create.OrderClass {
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

extension AlpacaTradingContracts.API.V2.Orders.Request.Create.PositionIntent {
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

extension AlpacaTradingContracts.API.V2.Orders.Request.Create.Side {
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

extension AlpacaTradingContracts.API.V2.Orders.Request.Create.TimeInForce {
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

extension AlpacaTradingContracts.API.V2.Orders.Request.Create.TypeValue {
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

extension AlpacaTradingContracts.API.V2.Orders.Request.Create {
    public enum EventOutcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yes
        case no
        case other(String)
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Request.Create {
    public enum OrderClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simple
        case bracket
        case oco
        case oto
        case mleg
        case other(String)
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Request.Create {
    public enum PositionIntent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyToOpen
        case buyToClose
        case sellToOpen
        case sellToClose
        case other(String)
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Request.Create {
    public enum Side: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buy
        case sell
        case other(String)
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopLoss: Hashable, Sendable, JSON.Coded {
        public var limitPrice: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var stopPrice: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(limitPrice: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, stopPrice: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.limitPrice = limitPrice
            self.stopPrice = stopPrice
        }
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TakeProfit: Hashable, Sendable, JSON.Coded {
        public var limitPrice: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(limitPrice: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.limitPrice = limitPrice
        }
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Request.Create {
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

extension AlpacaTradingContracts.API.V2.Orders.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case market
        case limit
        case stop
        case stopLimit
        case trailingStop
        case other(String)
    }
}

extension AlpacaTradingContracts.API.V2.Orders.Request.Replace.TimeInForce {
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

extension AlpacaTradingContracts.API.V2.Orders.Request.Replace {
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
