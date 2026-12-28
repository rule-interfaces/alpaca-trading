public import Alpaca_Trading_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AlpacaTradingContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Wallets: Wallets.Interface, Sendable {
        public protocol Interface {
            var fees: AlpacaTradingContracts.API.V2.Wallets.Fees { get }
            var transfers: AlpacaTradingContracts.API.V2.Wallets.Transfers { get }
            var travelRule: AlpacaTradingContracts.API.V2.Wallets.TravelRule { get }
            var whitelists: AlpacaTradingContracts.API.V2.Wallets.Whitelists { get }
            func get(_ query: AlpacaTradingContracts.API.V2.Wallets.Request.GetQuery) async throws(Alpaca.Trading.Failure) -> AlpacaTradingContracts.API.V2.Wallets.Reply.Get
        }
    }
}

extension AlpacaTradingContracts.API.V2.Wallets: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Wallets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/wallets"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.Wallets.Request.GetQuery.self)
    }
}

extension AlpacaTradingContracts.API.V2.Wallets {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.Wallets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var asset: String?
        public var chain: AlpacaTradingContracts.API.V2.Wallets.Request.GetQuery.Chain?
        public var network: AlpacaTradingContracts.API.V2.Wallets.Request.GetQuery.Network?

        public init(asset: String? = nil, chain: AlpacaTradingContracts.API.V2.Wallets.Request.GetQuery.Chain? = nil, network: AlpacaTradingContracts.API.V2.Wallets.Request.GetQuery.Network? = nil) {
            self.asset = asset
            self.chain = chain
            self.network = network
        }
    }
}

extension AlpacaTradingContracts.API.V2.Wallets {
    public enum Reply {}
}

extension AlpacaTradingContracts.API.V2.Wallets.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case cryptoWallet(Alpaca.Trading.CryptoWallet)
        indirect case list([Alpaca.Trading.CryptoWallet])
        case other(JSON)
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.Request.GetQuery.Chain {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Wallets.Request.GetQuery.Network {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Wallets.Request.GetQuery {
    public enum Chain: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sol = "SOL"
        case eth = "ETH"
        case btc = "BTC"
        case xrp = "XRP"
        case arb = "ARB"
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.Request.GetQuery {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ethereum
        case solana
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.Reply.Get {
    public static var coder: Alpaca.Trading.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .cryptoWallet(try Alpaca.Trading.CryptoWallet.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Alpaca.Trading.CryptoWallet.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cryptoWallet(let value): try Alpaca.Trading.CryptoWallet.coder.json(value)
                case .list(let value): try JSON.Array(Alpaca.Trading.CryptoWallet.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
