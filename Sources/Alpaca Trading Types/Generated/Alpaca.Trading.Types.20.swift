public import Coder
public import Decimal
public import IETF_RFC_9562
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Position: Hashable, Sendable, JSON.Coded {
        public var assetClass: Alpaca.Trading.Position.AssetClass
        public var assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var assetMarginable: Bool
        public var avgEntryPrice: String
        public var changeToday: String
        public var costBasis: String
        public var currentPrice: String
        public var exchange: Alpaca.Trading.Position.Exchange
        public var lastdayPrice: String
        public var marketValue: String
        public var qty: String
        public var side: Alpaca.Trading.Position.Side
        public var symbol: String
        public var unrealizedIntradayPl: String
        public var unrealizedIntradayPlpc: String
        public var unrealizedPl: String
        public var unrealizedPlpc: String
        public var avgEntrySwapRate: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var eventOutcome: Alpaca.Trading.Position.EventOutcome?
        public var prevSwapRate: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var qtyAvailable: String?
        public var swapRate: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var usd: Alpaca.Trading.USDPositionValues?

        public init(
            assetClass: Alpaca.Trading.Position.AssetClass,
            assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            assetMarginable: Bool,
            avgEntryPrice: String,
            changeToday: String,
            costBasis: String,
            currentPrice: String,
            exchange: Alpaca.Trading.Position.Exchange,
            lastdayPrice: String,
            marketValue: String,
            qty: String,
            side: Alpaca.Trading.Position.Side,
            symbol: String,
            unrealizedIntradayPl: String,
            unrealizedIntradayPlpc: String,
            unrealizedPl: String,
            unrealizedPlpc: String,
            avgEntrySwapRate: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            eventOutcome: Alpaca.Trading.Position.EventOutcome? = nil,
            prevSwapRate: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            qtyAvailable: String? = nil,
            swapRate: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            usd: Alpaca.Trading.USDPositionValues? = nil
        ) {
            self.assetClass = assetClass
            self.assetId = assetId
            self.assetMarginable = assetMarginable
            self.avgEntryPrice = avgEntryPrice
            self.changeToday = changeToday
            self.costBasis = costBasis
            self.currentPrice = currentPrice
            self.exchange = exchange
            self.lastdayPrice = lastdayPrice
            self.marketValue = marketValue
            self.qty = qty
            self.side = side
            self.symbol = symbol
            self.unrealizedIntradayPl = unrealizedIntradayPl
            self.unrealizedIntradayPlpc = unrealizedIntradayPlpc
            self.unrealizedPl = unrealizedPl
            self.unrealizedPlpc = unrealizedPlpc
            self.avgEntrySwapRate = avgEntrySwapRate
            self.eventOutcome = eventOutcome
            self.prevSwapRate = prevSwapRate
            self.qtyAvailable = qtyAvailable
            self.swapRate = swapRate
            self.usd = usd
        }
    }
}

extension Alpaca.Trading.Position.AssetClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us_equity": .usEquity
            case "us_option": .usOption
            case "crypto": .crypto
            case "crypto_perp": .cryptoPerp
            case "treasury": .treasury
            case "event_contract": .eventContract
            case "corporate": .corporate
            case "global_equity": .globalEquity
            case "us_index": .usIndex
            case "us_equity_chain": .usEquityChain
            case "ipo": .ipo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usEquity: "us_equity"
        case .usOption: "us_option"
        case .crypto: "crypto"
        case .cryptoPerp: "crypto_perp"
        case .treasury: "treasury"
        case .eventContract: "event_contract"
        case .corporate: "corporate"
        case .globalEquity: "global_equity"
        case .usIndex: "us_index"
        case .usEquityChain: "us_equity_chain"
        case .ipo: "ipo"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Position.EventOutcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "yes": .yes
            case "no": .no
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .yes: "yes"
        case .no: "no"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Position.Exchange {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMEX": .amex
            case "ARCA": .arca
            case "BATS": .bats
            case "NYSE": .nyse
            case "NASDAQ": .nasdaq
            case "NYSEARCA": .nysearca
            case "OTC": .otc
            case "CRYPTO": .crypto
            case "kalshi": .kalshi
            case "TXSE": .txse
            case "ERSX": .ersx
            case "CRXL": .crxl
            case "ASCX": .ascx
            case "INDEX": .index
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amex: "AMEX"
        case .arca: "ARCA"
        case .bats: "BATS"
        case .nyse: "NYSE"
        case .nasdaq: "NASDAQ"
        case .nysearca: "NYSEARCA"
        case .otc: "OTC"
        case .crypto: "CRYPTO"
        case .kalshi: "kalshi"
        case .txse: "TXSE"
        case .ersx: "ERSX"
        case .crxl: "CRXL"
        case .ascx: "ASCX"
        case .index: "INDEX"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Position.Side {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "long": .long
            case "short": .short
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .long: "long"
        case .short: "short"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Position {
    public enum AssetClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usEquity
        case usOption
        case crypto
        case cryptoPerp
        case treasury
        case eventContract
        case corporate
        case globalEquity
        case usIndex
        case usEquityChain
        case ipo
        case other(String)
    }
}

extension Alpaca.Trading.Position {
    public enum EventOutcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yes
        case no
        case other(String)
    }
}

extension Alpaca.Trading.Position {
    public enum Exchange: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amex
        case arca
        case bats
        case nyse
        case nasdaq
        case nysearca
        case otc
        case crypto
        case kalshi
        case txse
        case ersx
        case crxl
        case ascx
        case index
        case other(String)
    }
}

extension Alpaca.Trading.Position {
    public enum Side: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case long
        case short
        case other(String)
    }
}
