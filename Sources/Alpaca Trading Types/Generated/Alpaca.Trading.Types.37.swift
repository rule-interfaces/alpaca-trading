public import Coder
public import Decimal
public import IETF_RFC_9562
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityTradeDetail: Hashable, Sendable, JSON.Coded {
        public var assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var cumQty: Coder::Coder.Text<Decimal::Decimal.Format128>
        public var executionType: Alpaca.Trading.ActivityTradeDetail.ExecutionType
        public var leavesQty: Coder::Coder.Text<Decimal::Decimal.Format128>
        public var orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var orderStatus: String
        public var side: Alpaca.Trading.ActivityTradeDetail.Side
        public var symbol: String
        public var clientOrderId: String?
        public var commission: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var cusip: String?
        public var settlementCurrency: String?

        public init(
            assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            cumQty: Coder::Coder.Text<Decimal::Decimal.Format128>,
            executionType: Alpaca.Trading.ActivityTradeDetail.ExecutionType,
            leavesQty: Coder::Coder.Text<Decimal::Decimal.Format128>,
            orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            orderStatus: String,
            side: Alpaca.Trading.ActivityTradeDetail.Side,
            symbol: String,
            clientOrderId: String? = nil,
            commission: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            cusip: String? = nil,
            settlementCurrency: String? = nil
        ) {
            self.assetId = assetId
            self.cumQty = cumQty
            self.executionType = executionType
            self.leavesQty = leavesQty
            self.orderId = orderId
            self.orderStatus = orderStatus
            self.side = side
            self.symbol = symbol
            self.clientOrderId = clientOrderId
            self.commission = commission
            self.cusip = cusip
            self.settlementCurrency = settlementCurrency
        }
    }
}

extension Alpaca.Trading.ActivityTradeDetail.ExecutionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fill": .fill
            case "partial_fill": .partialFill
            case "trade_correct": .tradeCorrect
            case "trade_bust": .tradeBust
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fill: "fill"
        case .partialFill: "partial_fill"
        case .tradeCorrect: "trade_correct"
        case .tradeBust: "trade_bust"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.ActivityTradeDetail.Side {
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

extension Alpaca.Trading.ActivityTradeDetail {
    public enum ExecutionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fill
        case partialFill
        case tradeCorrect
        case tradeBust
        case other(String)
    }
}

extension Alpaca.Trading.ActivityTradeDetail {
    public enum Side: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buy
        case sell
        case other(String)
    }
}
