public import JSON
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MLegOrderLeg: Hashable, Sendable, JSON.Coded {
        public var ratioQty: String
        public var symbol: String
        public var positionIntent: Alpaca.Trading.MLegOrderLeg.PositionIntent?
        public var side: Alpaca.Trading.MLegOrderLeg.Side?

        public init(ratioQty: String, symbol: String, positionIntent: Alpaca.Trading.MLegOrderLeg.PositionIntent? = nil, side: Alpaca.Trading.MLegOrderLeg.Side? = nil) {
            self.ratioQty = ratioQty
            self.symbol = symbol
            self.positionIntent = positionIntent
            self.side = side
        }
    }
}

extension Alpaca.Trading.MLegOrderLeg.PositionIntent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "buy_to_open": .buyToOpen
            case "buy_to_close": .buyToClose
            case "sell_to_open": .sellToOpen
            case "sell_to_close": .sellToClose
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buyToOpen: "buy_to_open"
        case .buyToClose: "buy_to_close"
        case .sellToOpen: "sell_to_open"
        case .sellToClose: "sell_to_close"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.MLegOrderLeg.Side {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "buy": .buy
            case "sell": .sell
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buy: "buy"
        case .sell: "sell"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.MLegOrderLeg {
    public enum PositionIntent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyToOpen
        case buyToClose
        case sellToOpen
        case sellToClose
        case other(String)
    }
}

extension Alpaca.Trading.MLegOrderLeg {
    public enum Side: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buy
        case sell
        case other(String)
    }
}
