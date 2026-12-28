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

extension AlpacaTradingContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calendar: Calendar.Interface, Sendable {
        public protocol Interface {
            func get(
                market: String,
                _ query: AlpacaTradingContracts.API.V3.Calendar.Request.GetQuery
            ) async throws(Alpaca.Trading.Failure) -> HTTP.Reply.Message<AlpacaTradingContracts.API.V3.Calendar.Reply.GetHeaders, Alpaca.Trading.CalendarResponse>
        }
    }
}

extension AlpacaTradingContracts.API.V3.Calendar: HTTP.Interface {}

extension AlpacaTradingContracts.API.V3.Calendar.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/calendar"
        \.market
        HTTP.Query.form(AlpacaTradingContracts.API.V3.Calendar.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlpacaTradingContracts.API.V3.Calendar.Reply.GetHeaders>, HTTP.Reply.JSON<Alpaca.Trading.CalendarResponse.Codec>>,
            Alpaca.Trading.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlpacaTradingContracts.API.V3.Calendar.Reply.GetHeaders.self), HTTP.Reply.JSON(Alpaca.Trading.CalendarResponse.coder)),
            or: Alpaca.Trading.Failure.refusal
        )
    }
}

extension AlpacaTradingContracts.API.V3.Calendar {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V3.Calendar.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var timezone: String?

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, timezone: String? = nil) {
            self.start = start
            self.end = end
            self.timezone = timezone
        }
    }
}

extension AlpacaTradingContracts.API.V3.Calendar {
    public enum Reply {}
}

extension AlpacaTradingContracts.API.V3.Calendar.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension AlpacaTradingContracts.API.V3.Calendar.Reply.GetHeaders {
    public static var names: [String] { ["X-RateLimit-Limit", "X-RateLimit-Remaining", "X-RateLimit-Reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitReset: values.xRateLimitReset)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitReset: xRateLimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlpacaTradingContracts.API.V3.Calendar.Reply.GetHeaders {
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
