public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Locate: Hashable, Sendable, JSON.Coded {
        public var allOrNone: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var requestedQty: Int64
        public var status: Alpaca.Trading.Locate.Status
        public var symbol: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limitPrice: String?
        public var locatedPrice: String?
        public var locatedQty: Int64?
        public var rejectionReason: String?
        public var totalFee: String?

        public init(
            allOrNone: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            requestedQty: Int64,
            status: Alpaca.Trading.Locate.Status,
            symbol: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limitPrice: String? = nil,
            locatedPrice: String? = nil,
            locatedQty: Int64? = nil,
            rejectionReason: String? = nil,
            totalFee: String? = nil
        ) {
            self.allOrNone = allOrNone
            self.createdAt = createdAt
            self.id = id
            self.requestedQty = requestedQty
            self.status = status
            self.symbol = symbol
            self.expiresAt = expiresAt
            self.limitPrice = limitPrice
            self.locatedPrice = locatedPrice
            self.locatedQty = locatedQty
            self.rejectionReason = rejectionReason
            self.totalFee = totalFee
        }
    }
}

extension Alpaca.Trading.Locate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Locate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case rejected
        case other(String)
    }
}
