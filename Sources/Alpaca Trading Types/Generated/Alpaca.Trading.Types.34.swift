public import JSON
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocateQuoteError: Hashable, Sendable, JSON.Coded {
        public var code: Alpaca.Trading.LocateQuoteError.Code
        public var message: String
        public var symbol: String

        public init(code: Alpaca.Trading.LocateQuoteError.Code, message: String, symbol: String) {
            self.code = code
            self.message = message
            self.symbol = symbol
        }
    }
}

extension Alpaca.Trading.LocateQuoteError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "symbol_not_found": .symbolNotFound
            case "easy_to_borrow": .easyToBorrow
            case "threshold_security": .thresholdSecurity
            case "corporate_action": .corporateAction
            case "quote_unavailable": .quoteUnavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .symbolNotFound: "symbol_not_found"
        case .easyToBorrow: "easy_to_borrow"
        case .thresholdSecurity: "threshold_security"
        case .corporateAction: "corporate_action"
        case .quoteUnavailable: "quote_unavailable"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.LocateQuoteError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case symbolNotFound
        case easyToBorrow
        case thresholdSecurity
        case corporateAction
        case quoteUnavailable
        case other(String)
    }
}
