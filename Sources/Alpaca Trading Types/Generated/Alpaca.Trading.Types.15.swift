public import Coder
public import Decimal
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptionContract: Hashable, Sendable, JSON.Coded {
        public var expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var multiplier: Coder::Coder.Text<Decimal::Decimal.Format128>
        public var name: String
        public var ppind: Bool
        public var size: String
        public var status: Alpaca.Trading.OptionContract.Status
        public var strikePrice: Coder::Coder.Text<Decimal::Decimal.Format128>
        public var style: Alpaca.Trading.OptionContract.Style
        public var symbol: String
        public var tradable: Bool
        public var type: Alpaca.Trading.OptionContract.TypeValue
        public var underlyingAssetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var underlyingSymbol: String
        public var closePrice: String?
        public var closePriceDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var deliverables: [Alpaca.Trading.OptionDeliverable]?
        public var openInterest: String?
        public var openInterestDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var rootSymbol: String?

        public init(
            expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            multiplier: Coder::Coder.Text<Decimal::Decimal.Format128>,
            name: String,
            ppind: Bool,
            size: String,
            status: Alpaca.Trading.OptionContract.Status,
            strikePrice: Coder::Coder.Text<Decimal::Decimal.Format128>,
            style: Alpaca.Trading.OptionContract.Style,
            symbol: String,
            tradable: Bool,
            type: Alpaca.Trading.OptionContract.TypeValue,
            underlyingAssetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            underlyingSymbol: String,
            closePrice: String? = nil,
            closePriceDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            deliverables: [Alpaca.Trading.OptionDeliverable]? = nil,
            openInterest: String? = nil,
            openInterestDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            rootSymbol: String? = nil
        ) {
            self.expirationDate = expirationDate
            self.id = id
            self.multiplier = multiplier
            self.name = name
            self.ppind = ppind
            self.size = size
            self.status = status
            self.strikePrice = strikePrice
            self.style = style
            self.symbol = symbol
            self.tradable = tradable
            self.type = type
            self.underlyingAssetId = underlyingAssetId
            self.underlyingSymbol = underlyingSymbol
            self.closePrice = closePrice
            self.closePriceDate = closePriceDate
            self.deliverables = deliverables
            self.openInterest = openInterest
            self.openInterestDate = openInterestDate
            self.rootSymbol = rootSymbol
        }
    }
}

extension Alpaca.Trading.OptionContract.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.OptionContract.Style {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "american": .american
            case "european": .european
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .american: "american"
        case .european: "european"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.OptionContract.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "call": .call
            case "put": .put
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .call: "call"
        case .put: "put"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.OptionContract {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Alpaca.Trading.OptionContract {
    public enum Style: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case american
        case european
        case other(String)
    }
}

extension Alpaca.Trading.OptionContract {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case call
        case put
        case other(String)
    }
}
