public import Coder
public import Decimal
public import JSON
import JSON_Decimal
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct USDPositionValues: Hashable, Sendable, JSON.Coded {
        public var avgEntryPrice: Coder::Coder.Text<Decimal::Decimal.Format128>
        public var costBasis: Coder::Coder.Text<Decimal::Decimal.Format128>
        public var changeToday: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var currentPrice: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var lastdayPrice: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var marketValue: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var unrealizedIntradayPl: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var unrealizedIntradayPlpc: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var unrealizedPl: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var unrealizedPlpc: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            avgEntryPrice: Coder::Coder.Text<Decimal::Decimal.Format128>,
            costBasis: Coder::Coder.Text<Decimal::Decimal.Format128>,
            changeToday: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            currentPrice: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            lastdayPrice: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            marketValue: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            unrealizedIntradayPl: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            unrealizedIntradayPlpc: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            unrealizedPl: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            unrealizedPlpc: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.avgEntryPrice = avgEntryPrice
            self.costBasis = costBasis
            self.changeToday = changeToday
            self.currentPrice = currentPrice
            self.lastdayPrice = lastdayPrice
            self.marketValue = marketValue
            self.unrealizedIntradayPl = unrealizedIntradayPl
            self.unrealizedIntradayPlpc = unrealizedIntradayPlpc
            self.unrealizedPl = unrealizedPl
            self.unrealizedPlpc = unrealizedPlpc
        }
    }
}
