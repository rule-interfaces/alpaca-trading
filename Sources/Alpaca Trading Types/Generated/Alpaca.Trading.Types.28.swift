public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhitelistedAddress: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var asset: String?
        public var chain: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var status: Alpaca.Trading.WhitelistedAddress.Status?
        public var travelRuleInfo: Alpaca.Trading.TravelRuleInfo?

        public init(
            address: String? = nil,
            asset: String? = nil,
            chain: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            status: Alpaca.Trading.WhitelistedAddress.Status? = nil,
            travelRuleInfo: Alpaca.Trading.TravelRuleInfo? = nil
        ) {
            self.address = address
            self.asset = asset
            self.chain = chain
            self.createdAt = createdAt
            self.id = id
            self.status = status
            self.travelRuleInfo = travelRuleInfo
        }
    }
}

extension Alpaca.Trading.WhitelistedAddress.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "PENDING": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .pending: "PENDING"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.WhitelistedAddress {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case pending
        case other(String)
    }
}
