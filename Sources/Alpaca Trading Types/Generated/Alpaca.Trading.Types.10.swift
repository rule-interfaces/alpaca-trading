public import Coder
public import Decimal
public import IETF_RFC_9562
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asset: Hashable, Sendable, JSON.Coded {
        public var `class`: Alpaca.Trading.Asset.Class
        public var exchange: Alpaca.Trading.Asset.Exchange
        public var fractionable: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var marginable: Bool
        public var name: String
        public var shortable: Bool
        public var status: Alpaca.Trading.Asset.Status
        public var symbol: String
        public var tradable: Bool
        public var attributes: [Alpaca.Trading.Asset.Attributes]?
        public var borrowStatus: Alpaca.Trading.Asset.BorrowStatus?
        public var cusip: String?
        public var maintenanceMarginRequirement: Double?
        public var marginRequirementLong: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var marginRequirementShort: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var minOrderSize: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var minTradeIncrement: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var priceIncrement: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            class: Alpaca.Trading.Asset.Class,
            exchange: Alpaca.Trading.Asset.Exchange,
            fractionable: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            marginable: Bool,
            name: String,
            shortable: Bool,
            status: Alpaca.Trading.Asset.Status,
            symbol: String,
            tradable: Bool,
            attributes: [Alpaca.Trading.Asset.Attributes]? = nil,
            borrowStatus: Alpaca.Trading.Asset.BorrowStatus? = nil,
            cusip: String? = nil,
            maintenanceMarginRequirement: Double? = nil,
            marginRequirementLong: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            marginRequirementShort: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            minOrderSize: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            minTradeIncrement: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            priceIncrement: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.`class` = `class`
            self.exchange = exchange
            self.fractionable = fractionable
            self.id = id
            self.marginable = marginable
            self.name = name
            self.shortable = shortable
            self.status = status
            self.symbol = symbol
            self.tradable = tradable
            self.attributes = attributes
            self.borrowStatus = borrowStatus
            self.cusip = cusip
            self.maintenanceMarginRequirement = maintenanceMarginRequirement
            self.marginRequirementLong = marginRequirementLong
            self.marginRequirementShort = marginRequirementShort
            self.minOrderSize = minOrderSize
            self.minTradeIncrement = minTradeIncrement
            self.priceIncrement = priceIncrement
        }
    }
}

extension Alpaca.Trading.Asset.Attributes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ptp_no_exception": .ptpNoException
            case "ptp_with_exception": .ptpWithException
            case "ipo": .ipo
            case "has_options": .hasOptions
            case "options_late_close": .optionsLateClose
            case "fractional_eh_enabled": .fractionalEhEnabled
            case "overnight_tradable": .overnightTradable
            case "overnight_halted": .overnightHalted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ptpNoException: "ptp_no_exception"
        case .ptpWithException: "ptp_with_exception"
        case .ipo: "ipo"
        case .hasOptions: "has_options"
        case .optionsLateClose: "options_late_close"
        case .fractionalEhEnabled: "fractional_eh_enabled"
        case .overnightTradable: "overnight_tradable"
        case .overnightHalted: "overnight_halted"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Asset.BorrowStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "easy_to_borrow": .easyToBorrow
            case "hard_to_borrow": .hardToBorrow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .easyToBorrow: "easy_to_borrow"
        case .hardToBorrow: "hard_to_borrow"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Asset.Class {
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

extension Alpaca.Trading.Asset.Exchange {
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
            case "TXSE": .txse
            case "ERSX": .ersx
            case "CRXL": .crxl
            case "ASCX": .ascx
            case "INDEX": .index
            case "kalshi": .kalshi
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
        case .txse: "TXSE"
        case .ersx: "ERSX"
        case .crxl: "CRXL"
        case .ascx: "ASCX"
        case .index: "INDEX"
        case .kalshi: "kalshi"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Asset.Status {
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

extension Alpaca.Trading.Asset {
    public enum Attributes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ptpNoException
        case ptpWithException
        case ipo
        case hasOptions
        case optionsLateClose
        case fractionalEhEnabled
        case overnightTradable
        case overnightHalted
        case other(String)
    }
}

extension Alpaca.Trading.Asset {
    public enum BorrowStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case easyToBorrow
        case hardToBorrow
        case other(String)
    }
}

extension Alpaca.Trading.Asset {
    public enum Class: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Alpaca.Trading.Asset {
    public enum Exchange: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amex
        case arca
        case bats
        case nyse
        case nasdaq
        case nysearca
        case otc
        case crypto
        case txse
        case ersx
        case crxl
        case ascx
        case index
        case kalshi
        case other(String)
    }
}

extension Alpaca.Trading.Asset {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
