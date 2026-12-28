public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clock: Hashable, Sendable, JSON.Coded {
        public var isMarketDay: Bool
        public var market: Alpaca.Trading.MarketDetail
        public var nextMarketClose: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var nextMarketOpen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var phase: Alpaca.Trading.Clock.Phase
        public var phaseUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            isMarketDay: Bool,
            market: Alpaca.Trading.MarketDetail,
            nextMarketClose: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            nextMarketOpen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            phase: Alpaca.Trading.Clock.Phase,
            phaseUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.isMarketDay = isMarketDay
            self.market = market
            self.nextMarketClose = nextMarketClose
            self.nextMarketOpen = nextMarketOpen
            self.phase = phase
            self.phaseUntil = phaseUntil
            self.timestamp = timestamp
        }
    }
}

extension Alpaca.Trading.Clock.Phase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "closed": .closed
            case "overnight": .overnight
            case "pre": .pre
            case "core": .core
            case "lunch": .lunch
            case "post": .post
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closed: "closed"
        case .overnight: "overnight"
        case .pre: "pre"
        case .core: "core"
        case .lunch: "lunch"
        case .post: "post"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Clock {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case overnight
        case pre
        case core
        case lunch
        case post
        case other(String)
    }
}
