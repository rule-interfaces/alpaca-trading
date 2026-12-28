public import Alpaca_Trading_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlpacaTradingContracts.API.V2.Tokenization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mint: Mint.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.CreateHeaders,
                _ request: AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.Create
            ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.TokenizationMintResponse
        }
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Mint: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Tokenization.Mint.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/tokenization/mint"
        HTTP.Header.record(AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.CreateHeaders.self)
        HTTP.Body.json(AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.Create.self)
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Mint {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.Tokenization.Mint.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Mint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var issuer: AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.Create.Issuer
        public var network: AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.Create.Network
        public var qty: String
        public var underlyingSymbol: String
        public var walletAddress: String
        public var clientRequestId: String?

        public init(
            issuer: AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.Create.Issuer,
            network: AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.Create.Network,
            qty: String,
            underlyingSymbol: String,
            walletAddress: String,
            clientRequestId: String? = nil
        ) {
            self.issuer = issuer
            self.network = network
            self.qty = qty
            self.underlyingSymbol = underlyingSymbol
            self.walletAddress = walletAddress
            self.clientRequestId = clientRequestId
        }
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.Create.Issuer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "binance": .binance
            case "bitget": .bitget
            case "coinbase": .coinbase
            case "ondo": .ondo
            case "robinhood": .robinhood
            case "st0x": .st0x
            case "xstocks": .xstocks
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .binance: "binance"
        case .bitget: "bitget"
        case .coinbase: "coinbase"
        case .ondo: "ondo"
        case .robinhood: "robinhood"
        case .st0x: "st0x"
        case .xstocks: "xstocks"
        case .other(let value): value
        }
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.Create.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arbitrum": .arbitrum
            case "base": .base
            case "binance": .binance
            case "cronos": .cronos
            case "ethereum": .ethereum
            case "hypercore": .hypercore
            case "hyperevm": .hyperevm
            case "mantle": .mantle
            case "robinhood": .robinhood
            case "solana": .solana
            case "ton": .ton
            case "tron": .tron
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arbitrum: "arbitrum"
        case .base: "base"
        case .binance: "binance"
        case .cronos: "cronos"
        case .ethereum: "ethereum"
        case .hypercore: "hypercore"
        case .hyperevm: "hyperevm"
        case .mantle: "mantle"
        case .robinhood: "robinhood"
        case .solana: "solana"
        case .ton: "ton"
        case .tron: "tron"
        case .other(let value): value
        }
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.Create {
    public enum Issuer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case binance
        case bitget
        case coinbase
        case ondo
        case robinhood
        case st0x
        case xstocks
        case other(String)
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.Create {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arbitrum
        case base
        case binance
        case cronos
        case ethereum
        case hypercore
        case hyperevm
        case mantle
        case robinhood
        case solana
        case ton
        case tron
        case other(String)
    }
}
