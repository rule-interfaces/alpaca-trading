public import Alpaca_Trading_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlpacaTradingContracts.API.V2.Wallets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Whitelists: Whitelists.Interface, Sendable {
        public protocol Interface {
            var travelRuleInfo: AlpacaTradingContracts.API.V2.Wallets.Whitelists.TravelRuleInfo { get }
            func list() async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.WhitelistedAddress]
            func create(_ request: AlpacaTradingContracts.API.V2.Wallets.Whitelists.Request.Create) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.WhitelistedAddress
            func delete(whitelistedAddressId: String) async throws(Alpaca.Trading.Failure)
        }
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.Whitelists: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Wallets.Whitelists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/wallets/whitelists"
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.Whitelists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/wallets/whitelists"
        HTTP.Body.json(AlpacaTradingContracts.API.V2.Wallets.Whitelists.Request.Create.self)
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.Whitelists.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/wallets/whitelists"
        \.whitelistedAddressId
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.Whitelists {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.Wallets.Whitelists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var asset: String?
        public var chain: AlpacaTradingContracts.API.V2.Wallets.Whitelists.Request.Create.Chain?
        public var travelRuleInfo: Alpaca.Trading.TravelRuleInfo?

        public init(
            address: String? = nil,
            asset: String? = nil,
            chain: AlpacaTradingContracts.API.V2.Wallets.Whitelists.Request.Create.Chain? = nil,
            travelRuleInfo: Alpaca.Trading.TravelRuleInfo? = nil
        ) {
            self.address = address
            self.asset = asset
            self.chain = chain
            self.travelRuleInfo = travelRuleInfo
        }
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.Whitelists.Request.Create.Chain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SOL": .sol
            case "ETH": .eth
            case "BTC": .btc
            case "XRP": .xrp
            case "ARB": .arb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sol: "SOL"
        case .eth: "ETH"
        case .btc: "BTC"
        case .xrp: "XRP"
        case .arb: "ARB"
        case .other(let value): value
        }
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.Whitelists.Request.Create {
    public enum Chain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sol
        case eth
        case btc
        case xrp
        case arb
        case other(String)
    }
}
