public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CryptoTransfer: Hashable, Sendable, JSON.Coded {
        public var amount: String?
        public var asset: String?
        public var chain: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var direction: Alpaca.Trading.CryptoTransfer.Direction?
        public var fees: String?
        public var fromAddress: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var networkFee: String?
        public var status: Alpaca.Trading.CryptoTransfer.Status?
        public var toAddress: String?
        public var txHash: String?
        public var usdValue: String?

        public init(
            amount: String? = nil,
            asset: String? = nil,
            chain: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            direction: Alpaca.Trading.CryptoTransfer.Direction? = nil,
            fees: String? = nil,
            fromAddress: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            networkFee: String? = nil,
            status: Alpaca.Trading.CryptoTransfer.Status? = nil,
            toAddress: String? = nil,
            txHash: String? = nil,
            usdValue: String? = nil
        ) {
            self.amount = amount
            self.asset = asset
            self.chain = chain
            self.createdAt = createdAt
            self.direction = direction
            self.fees = fees
            self.fromAddress = fromAddress
            self.id = id
            self.networkFee = networkFee
            self.status = status
            self.toAddress = toAddress
            self.txHash = txHash
            self.usdValue = usdValue
        }
    }
}

extension Alpaca.Trading.CryptoTransfer.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCOMING": .incoming
            case "OUTGOING": .outgoing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .incoming: "INCOMING"
        case .outgoing: "OUTGOING"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.CryptoTransfer.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROCESSING": .processing
            case "FAILED": .failed
            case "COMPLETE": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processing: "PROCESSING"
        case .failed: "FAILED"
        case .complete: "COMPLETE"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.CryptoTransfer {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incoming
        case outgoing
        case other(String)
    }
}

extension Alpaca.Trading.CryptoTransfer {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processing
        case failed
        case complete
        case other(String)
    }
}
