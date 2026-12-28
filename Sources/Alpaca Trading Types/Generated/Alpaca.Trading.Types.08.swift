public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortfolioHistory: Hashable, Sendable, JSON.Coded {
        public var equity: [Double?]
        public var profitLoss: [Double?]
        public var profitLossPct: [Double?]
        public var timeframe: Alpaca.Trading.PortfolioHistory.Timeframe
        public var timestamp: [Int64]
        public var baseValue: Double?
        public var baseValueAsof: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var cashflow: [String: [Double]]?

        public init(
            equity: [Double?],
            profitLoss: [Double?],
            profitLossPct: [Double?],
            timeframe: Alpaca.Trading.PortfolioHistory.Timeframe,
            timestamp: [Int64],
            baseValue: Double? = nil,
            baseValueAsof: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            cashflow: [String: [Double]]? = nil
        ) {
            self.equity = equity
            self.profitLoss = profitLoss
            self.profitLossPct = profitLossPct
            self.timeframe = timeframe
            self.timestamp = timestamp
            self.baseValue = baseValue
            self.baseValueAsof = baseValueAsof
            self.cashflow = cashflow
        }
    }
}

extension Alpaca.Trading.PortfolioHistory.Timeframe {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1D": ._1D
            case "1H": ._1H
            case "15Min": ._15Min
            case "5Min": ._5Min
            case "1Min": ._1Min
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1D: "1D"
        case ._1H: "1H"
        case ._15Min: "15Min"
        case ._5Min: "5Min"
        case ._1Min: "1Min"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.PortfolioHistory {
    public enum Timeframe: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1D
        case _1H
        case _15Min
        case _5Min
        case _1Min
        case other(String)
    }
}
