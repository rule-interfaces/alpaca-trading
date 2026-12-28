public import JSON
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountConfigurations: Hashable, Sendable, JSON.Coded {
        public var disableOvernightTrading: Bool?
        public var fractionalTrading: Bool?
        public var maxMarginMultiplier: String?
        public var maxOptionsTradingLevel: Int64?
        public var noShorting: Bool?
        public var ptpNoExceptionEntry: Bool?
        public var suspendTrade: Bool?
        public var tradeConfirmEmail: Alpaca.Trading.AccountConfigurations.TradeConfirmEmail?

        public init(
            disableOvernightTrading: Bool? = nil,
            fractionalTrading: Bool? = nil,
            maxMarginMultiplier: String? = nil,
            maxOptionsTradingLevel: Int64? = nil,
            noShorting: Bool? = nil,
            ptpNoExceptionEntry: Bool? = nil,
            suspendTrade: Bool? = nil,
            tradeConfirmEmail: Alpaca.Trading.AccountConfigurations.TradeConfirmEmail? = nil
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

extension Alpaca.Trading.AccountConfigurations.TradeConfirmEmail {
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

extension Alpaca.Trading.AccountConfigurations {
    public enum TradeConfirmEmail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case other(String)
    }
}
