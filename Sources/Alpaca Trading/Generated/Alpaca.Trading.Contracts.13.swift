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
public import JSON
import JSON_IETF_RFC_3339

extension AlpacaTradingContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calendar: Calendar.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AlpacaTradingContracts.API.V2.Calendar.Request.ListQuery
            ) async throws(Alpaca.Trading.Failure) -> HTTP.Reply.Message<AlpacaTradingContracts.API.V2.Calendar.Reply.ListHeaders, [Alpaca.Trading.LegacyCalendarDay]>
        }
    }
}

extension AlpacaTradingContracts.API.V2.Calendar: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Calendar.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/calendar"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.Calendar.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlpacaTradingContracts.API.V2.Calendar.Reply.ListHeaders>, HTTP.Reply.JSON<[Alpaca.Trading.LegacyCalendarDay].Codec>>,
            Alpaca.Trading.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlpacaTradingContracts.API.V2.Calendar.Reply.ListHeaders.self), HTTP.Reply.JSON([Alpaca.Trading.LegacyCalendarDay].coder)),
            or: Alpaca.Trading.Failure.refusal
        )
    }
}

extension AlpacaTradingContracts.API.V2.Calendar {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.Calendar.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateType: AlpacaTradingContracts.API.V2.Calendar.Request.ListQuery.DateType?

        public init(
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateType: AlpacaTradingContracts.API.V2.Calendar.Request.ListQuery.DateType? = nil
        ) {
            self.start = start
            self.end = end
            self.dateType = dateType
        }
    }
}

extension AlpacaTradingContracts.API.V2.Calendar {
    public enum Reply {}
}

extension AlpacaTradingContracts.API.V2.Calendar.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRateLimitLimit: Int64?
        public var xRateLimitRemaining: Int64?
        public var xRateLimitReset: Int64?

        public init(xRateLimitLimit: Int64? = nil, xRateLimitRemaining: Int64? = nil, xRateLimitReset: Int64? = nil) {
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitReset = xRateLimitReset
        }
    }
}

extension AlpacaTradingContracts.API.V2.Calendar.Request.ListQuery.DateType {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Calendar.Request.ListQuery {
    public enum DateType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case trading = "TRADING"
        case settlement = "SETTLEMENT"
    }
}

extension AlpacaTradingContracts.API.V2.Calendar.Reply.ListHeaders {
    public static var names: [String] { ["X-RateLimit-Limit", "X-RateLimit-Remaining", "X-RateLimit-Reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitReset: values.xRateLimitReset)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitReset: xRateLimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlpacaTradingContracts.API.V2.Calendar.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-RateLimit-Limit")
        public var xRateLimitLimit: Int64?
        @Named("X-RateLimit-Remaining")
        public var xRateLimitRemaining: Int64?
        @Named("X-RateLimit-Reset")
        public var xRateLimitReset: Int64?

        public init(xRateLimitLimit: Int64? = nil, xRateLimitRemaining: Int64? = nil, xRateLimitReset: Int64? = nil) {
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitReset = xRateLimitReset
        }
    }
}
