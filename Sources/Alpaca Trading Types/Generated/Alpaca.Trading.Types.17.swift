public import Coder
public import Decimal
public import IETF_RFC_3339
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedInstructions: Hashable, Sendable, JSON.Coded {
        public var algorithm: Alpaca.Trading.AdvancedInstructions.Algorithm?
        public var destination: Alpaca.Trading.AdvancedInstructions.Destination?
        public var displayQty: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var maxPercentage: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            algorithm: Alpaca.Trading.AdvancedInstructions.Algorithm? = nil,
            destination: Alpaca.Trading.AdvancedInstructions.Destination? = nil,
            displayQty: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maxPercentage: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.algorithm = algorithm
            self.destination = destination
            self.displayQty = displayQty
            self.endTime = endTime
            self.maxPercentage = maxPercentage
            self.startTime = startTime
        }
    }
}

extension Alpaca.Trading.AdvancedInstructions.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DMA": .dma
            case "TWAP": .twap
            case "VWAP": .vwap
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dma: "DMA"
        case .twap: "TWAP"
        case .vwap: "VWAP"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.AdvancedInstructions.Destination {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NYSE": .nyse
            case "NASDAQ": .nasdaq
            case "ARCA": .arca
            case "IEX": .iex
            case "MEMX": .memx
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nyse: "NYSE"
        case .nasdaq: "NASDAQ"
        case .arca: "ARCA"
        case .iex: "IEX"
        case .memx: "MEMX"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.AdvancedInstructions {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dma
        case twap
        case vwap
        case other(String)
    }
}

extension Alpaca.Trading.AdvancedInstructions {
    public enum Destination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nyse
        case nasdaq
        case arca
        case iex
        case memx
        case other(String)
    }
}
