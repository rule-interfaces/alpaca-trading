public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenizationRequest: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var issuer: Alpaca.Trading.TokenizationRequest.Issuer
        public var network: Alpaca.Trading.TokenizationRequest.Network
        public var qty: String
        public var status: Alpaca.Trading.TokenizationRequest.Status
        public var tokenSymbol: String
        public var tokenizationRequestId: String
        public var type: Alpaca.Trading.TokenizationRequest.TypeValue
        public var underlyingSymbol: String
        public var walletAddress: String
        public var account: String?
        public var clientAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var clientExternalAccountId: String?
        public var clientRequestId: String?
        public var fees: String?
        public var issuerAccount: String?
        public var issuerRequestId: String?
        public var transferStatus: Alpaca.Trading.TokenizationRequest.TransferStatus?
        public var txHash: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            issuer: Alpaca.Trading.TokenizationRequest.Issuer,
            network: Alpaca.Trading.TokenizationRequest.Network,
            qty: String,
            status: Alpaca.Trading.TokenizationRequest.Status,
            tokenSymbol: String,
            tokenizationRequestId: String,
            type: Alpaca.Trading.TokenizationRequest.TypeValue,
            underlyingSymbol: String,
            walletAddress: String,
            account: String? = nil,
            clientAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            clientExternalAccountId: String? = nil,
            clientRequestId: String? = nil,
            fees: String? = nil,
            issuerAccount: String? = nil,
            issuerRequestId: String? = nil,
            transferStatus: Alpaca.Trading.TokenizationRequest.TransferStatus? = nil,
            txHash: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.issuer = issuer
            self.network = network
            self.qty = qty
            self.status = status
            self.tokenSymbol = tokenSymbol
            self.tokenizationRequestId = tokenizationRequestId
            self.type = type
            self.underlyingSymbol = underlyingSymbol
            self.walletAddress = walletAddress
            self.account = account
            self.clientAccountId = clientAccountId
            self.clientExternalAccountId = clientExternalAccountId
            self.clientRequestId = clientRequestId
            self.fees = fees
            self.issuerAccount = issuerAccount
            self.issuerRequestId = issuerRequestId
            self.transferStatus = transferStatus
            self.txHash = txHash
            self.updatedAt = updatedAt
        }
    }
}

extension Alpaca.Trading.TokenizationRequest.Issuer {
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

extension Alpaca.Trading.TokenizationRequest.Network {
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

extension Alpaca.Trading.TokenizationRequest.Status {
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

extension Alpaca.Trading.TokenizationRequest.TransferStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "completed": .completed
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .completed: "completed"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.TokenizationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mint": .mint
            case "redeem": .redeem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mint: "mint"
        case .redeem: "redeem"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.TokenizationRequest {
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

extension Alpaca.Trading.TokenizationRequest {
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

extension Alpaca.Trading.TokenizationRequest {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case rejected
        case completed
        case other(String)
    }
}

extension Alpaca.Trading.TokenizationRequest {
    public enum TransferStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case rejected
        case other(String)
    }
}

extension Alpaca.Trading.TokenizationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mint
        case redeem
        case other(String)
    }
}
