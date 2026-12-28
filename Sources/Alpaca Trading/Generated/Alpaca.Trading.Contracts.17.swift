public import Alpaca_Trading_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension AlpacaTradingContracts.API.V2.Options {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contracts: Contracts.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.OptionContractsResponse
            func get(symbolOrId: String) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.OptionContract
        }
    }
}

extension AlpacaTradingContracts.API.V2.Options.Contracts: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Options.Contracts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/options/contracts"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery.self)
    }
}

extension AlpacaTradingContracts.API.V2.Options.Contracts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/options/contracts"
        \.symbolOrId
    }
}

extension AlpacaTradingContracts.API.V2.Options.Contracts {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.Options.Contracts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var underlyingSymbols: String?
        public var showDeliverables: Bool?
        public var status: AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery.Status?
        public var expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var expirationDateGte: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var expirationDateLte: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var rootSymbol: String?
        public var type: AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery.TypeValue?
        public var style: AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery.Style?
        public var strikePriceGte: Double?
        public var strikePriceLte: Double?
        public var pageToken: String?
        public var limit: Int64?
        public var ppind: Bool?

        public init(
            underlyingSymbols: String? = nil,
            showDeliverables: Bool? = nil,
            status: AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery.Status? = nil,
            expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            expirationDateGte: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            expirationDateLte: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            rootSymbol: String? = nil,
            type: AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery.TypeValue? = nil,
            style: AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery.Style? = nil,
            strikePriceGte: Double? = nil,
            strikePriceLte: Double? = nil,
            pageToken: String? = nil,
            limit: Int64? = nil,
            ppind: Bool? = nil
        ) {
            self.underlyingSymbols = underlyingSymbols
            self.showDeliverables = showDeliverables
            self.status = status
            self.expirationDate = expirationDate
            self.expirationDateGte = expirationDateGte
            self.expirationDateLte = expirationDateLte
            self.rootSymbol = rootSymbol
            self.type = type
            self.style = style
            self.strikePriceGte = strikePriceGte
            self.strikePriceLte = strikePriceLte
            self.pageToken = pageToken
            self.limit = limit
            self.ppind = ppind
        }
    }
}

extension AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery.Style {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case inactive
    }
}

extension AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case call
        case put
    }
}

extension AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery {
    public enum Style: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case american
        case european
    }
}
