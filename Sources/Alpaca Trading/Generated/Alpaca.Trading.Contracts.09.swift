public import Alpaca_Trading_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension AlpacaTradingContracts.API.V2.Account.Portfolio {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery
            ) async throws(Alpaca.Trading.Failure) -> HTTP.Reply.Message<AlpacaTradingContracts.API.V2.Account.Portfolio.History.Reply.GetHeaders, Alpaca.Trading.PortfolioHistory>
        }
    }
}

extension AlpacaTradingContracts.API.V2.Account.Portfolio.History: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Account.Portfolio.History.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/account/portfolio/history"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlpacaTradingContracts.API.V2.Account.Portfolio.History.Reply.GetHeaders>, HTTP.Reply.JSON<Alpaca.Trading.PortfolioHistory.Codec>>,
            Alpaca.Trading.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlpacaTradingContracts.API.V2.Account.Portfolio.History.Reply.GetHeaders.self), HTTP.Reply.JSON(Alpaca.Trading.PortfolioHistory.coder)),
            or: Alpaca.Trading.Failure.refusal
        )
    }
}

extension AlpacaTradingContracts.API.V2.Account.Portfolio.History {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var period: String?
        public var timeframe: AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.Timeframe?
        public var intradayReporting: AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.IntradayReporting?
        public var start: String?
        public var pnlReset: AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.PnlReset?
        public var end: String?
        public var extendedHours: String?
        public var cashflowTypes: String?
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            period: String? = nil,
            timeframe: AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.Timeframe? = nil,
            intradayReporting: AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.IntradayReporting? = nil,
            start: String? = nil,
            pnlReset: AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.PnlReset? = nil,
            end: String? = nil,
            extendedHours: String? = nil,
            cashflowTypes: String? = nil,
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.period = period
            self.timeframe = timeframe
            self.intradayReporting = intradayReporting
            self.start = start
            self.pnlReset = pnlReset
            self.end = end
            self.extendedHours = extendedHours
            self.cashflowTypes = cashflowTypes
            self.dateStart = dateStart
            self.dateEnd = dateEnd
        }
    }
}

extension AlpacaTradingContracts.API.V2.Account.Portfolio.History {
    public enum Reply {}
}

extension AlpacaTradingContracts.API.V2.Account.Portfolio.History.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var deprecatedParams: String?

        public init(deprecatedParams: String? = nil) {
            self.deprecatedParams = deprecatedParams
        }
    }
}

extension AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.Timeframe {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.IntradayReporting {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.PnlReset {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery {
    public enum Timeframe: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _1D = "1D"
        case _1H = "1H"
        case _15Min = "15Min"
        case _5Min = "5Min"
        case _1Min = "1Min"
    }
}

extension AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery {
    public enum IntradayReporting: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case marketHours = "market_hours"
        case extendedHours = "extended_hours"
        case continuous
    }
}

extension AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery {
    public enum PnlReset: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noReset = "no_reset"
        case perDay = "per_day"
    }
}

extension AlpacaTradingContracts.API.V2.Account.Portfolio.History.Reply.GetHeaders {
    public static var names: [String] { ["Deprecated-Params"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(deprecatedParams: values.deprecatedParams)
    }

    public var values: Values { .init(deprecatedParams: deprecatedParams) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlpacaTradingContracts.API.V2.Account.Portfolio.History.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Deprecated-Params")
        public var deprecatedParams: String?

        public init(deprecatedParams: String? = nil) {
            self.deprecatedParams = deprecatedParams
        }
    }
}
