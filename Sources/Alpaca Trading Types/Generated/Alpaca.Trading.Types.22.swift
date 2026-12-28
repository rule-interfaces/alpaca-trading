public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenizationMintResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var issuer: Alpaca.Trading.TokenizationMintResponse.Issuer
        public var network: Alpaca.Trading.TokenizationMintResponse.Network
        public var qty: String
        public var status: Alpaca.Trading.TokenizationMintResponse.Status
        public var tokenSymbol: String
        public var tokenizationRequestId: String
        public var underlyingSymbol: String
        public var clientRequestId: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            issuer: Alpaca.Trading.TokenizationMintResponse.Issuer,
            network: Alpaca.Trading.TokenizationMintResponse.Network,
            qty: String,
            status: Alpaca.Trading.TokenizationMintResponse.Status,
            tokenSymbol: String,
            tokenizationRequestId: String,
            underlyingSymbol: String,
            clientRequestId: String? = nil
        ) {
            self.createdAt = createdAt
            self.issuer = issuer
            self.network = network
            self.qty = qty
            self.status = status
            self.tokenSymbol = tokenSymbol
            self.tokenizationRequestId = tokenizationRequestId
            self.underlyingSymbol = underlyingSymbol
            self.clientRequestId = clientRequestId
        }
    }
}

extension Alpaca.Trading.TokenizationMintResponse.Issuer {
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

extension Alpaca.Trading.TokenizationMintResponse.Network {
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

extension Alpaca.Trading.TokenizationMintResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "rejected": .rejected
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .rejected: "rejected"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.TokenizationMintResponse {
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

extension Alpaca.Trading.TokenizationMintResponse {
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

extension Alpaca.Trading.TokenizationMintResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case rejected
        case completed
        case other(String)
    }
}
