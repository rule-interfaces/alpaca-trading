public import Alpaca_Trading_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlpacaTradingContracts.API.V2.Account {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configurations: Configurations.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.AccountConfigurations
            func update(_ request: AlpacaTradingContracts.API.V2.Account.Configurations.Request.Update) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.AccountConfigurations
        }
    }
}

extension AlpacaTradingContracts.API.V2.Account.Configurations: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Account.Configurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/account/configurations"
    }
}

extension AlpacaTradingContracts.API.V2.Account.Configurations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/account/configurations"
        HTTP.Body.json(AlpacaTradingContracts.API.V2.Account.Configurations.Request.Update.self)
    }
}

extension AlpacaTradingContracts.API.V2.Account.Configurations {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.Account.Configurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var disableOvernightTrading: Bool?
        public var fractionalTrading: Bool?
        public var maxMarginMultiplier: String?
        public var maxOptionsTradingLevel: Int64?
        public var noShorting: Bool?
        public var ptpNoExceptionEntry: Bool?
        public var suspendTrade: Bool?
        public var tradeConfirmEmail: AlpacaTradingContracts.API.V2.Account.Configurations.Request.Update.TradeConfirmEmail?

        public init(
            disableOvernightTrading: Bool? = nil,
            fractionalTrading: Bool? = nil,
            maxMarginMultiplier: String? = nil,
            maxOptionsTradingLevel: Int64? = nil,
            noShorting: Bool? = nil,
            ptpNoExceptionEntry: Bool? = nil,
            suspendTrade: Bool? = nil,
            tradeConfirmEmail: AlpacaTradingContracts.API.V2.Account.Configurations.Request.Update.TradeConfirmEmail? = nil
        ) {
            self.disableOvernightTrading = disableOvernightTrading
            self.fractionalTrading = fractionalTrading
            self.maxMarginMultiplier = maxMarginMultiplier
            self.maxOptionsTradingLevel = maxOptionsTradingLevel
            self.noShorting = noShorting
            self.ptpNoExceptionEntry = ptpNoExceptionEntry
            self.suspendTrade = suspendTrade
            self.tradeConfirmEmail = tradeConfirmEmail
        }
    }
}

extension AlpacaTradingContracts.API.V2.Account.Configurations.Request.Update.TradeConfirmEmail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension AlpacaTradingContracts.API.V2.Account.Configurations.Request.Update {
    public enum TradeConfirmEmail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case other(String)
    }
}
