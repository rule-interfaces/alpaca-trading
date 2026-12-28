public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptionDeliverable: Hashable, Sendable, JSON.Coded {
        public var allocationPercentage: String
        public var amount: String
        public var delayedSettlement: Bool
        public var settlementMethod: Alpaca.Trading.OptionDeliverable.SettlementMethod
        public var settlementType: Alpaca.Trading.OptionDeliverable.SettlementType
        public var symbol: String
        public var type: Alpaca.Trading.OptionDeliverable.TypeValue
        public var assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            allocationPercentage: String,
            amount: String,
            delayedSettlement: Bool,
            settlementMethod: Alpaca.Trading.OptionDeliverable.SettlementMethod,
            settlementType: Alpaca.Trading.OptionDeliverable.SettlementType,
            symbol: String,
            type: Alpaca.Trading.OptionDeliverable.TypeValue,
            assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.allocationPercentage = allocationPercentage
            self.amount = amount
            self.delayedSettlement = delayedSettlement
            self.settlementMethod = settlementMethod
            self.settlementType = settlementType
            self.symbol = symbol
            self.type = type
            self.assetId = assetId
        }
    }
}

extension Alpaca.Trading.OptionDeliverable.SettlementMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BTOB": .btob
            case "CADF": .cadf
            case "CAFX": .cafx
            case "CCC": .ccc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .btob: "BTOB"
        case .cadf: "CADF"
        case .cafx: "CAFX"
        case .ccc: "CCC"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.OptionDeliverable.SettlementType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "T+0": .t0
            case "T+1": .tPlusOne
            case "T+2": .t2
            case "T+3": .t3
            case "T+4": .t4
            case "T+5": .t5
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .t0: "T+0"
        case .tPlusOne: "T+1"
        case .t2: "T+2"
        case .t3: "T+3"
        case .t4: "T+4"
        case .t5: "T+5"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.OptionDeliverable.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cash": .cash
            case "equity": .equity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cash: "cash"
        case .equity: "equity"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.OptionDeliverable {
    public enum SettlementMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case btob
        case cadf
        case cafx
        case ccc
        case other(String)
    }
}

extension Alpaca.Trading.OptionDeliverable {
    public enum SettlementType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case t0
        case tPlusOne
        case t2
        case t3
        case t4
        case t5
        case other(String)
    }
}

extension Alpaca.Trading.OptionDeliverable {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cash
        case equity
        case other(String)
    }
}
