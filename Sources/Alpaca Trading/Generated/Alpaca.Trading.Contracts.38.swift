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
    public struct Clock: Clock.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AlpacaTradingContracts.API.V3.Clock.Request.GetQuery
            ) async throws(Alpaca.Trading.Failure) -> HTTP.Reply.Message<AlpacaTradingContracts.API.V3.Clock.Reply.GetHeaders, Alpaca.Trading.ClockResponse>
        }
    }
}

extension AlpacaTradingContracts.API.V3.Clock: HTTP.Interface {}

extension AlpacaTradingContracts.API.V3.Clock.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/clock"
        HTTP.Query.form(AlpacaTradingContracts.API.V3.Clock.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlpacaTradingContracts.API.V3.Clock.Reply.GetHeaders>, HTTP.Reply.JSON<Alpaca.Trading.ClockResponse.Codec>>,
            Alpaca.Trading.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlpacaTradingContracts.API.V3.Clock.Reply.GetHeaders.self), HTTP.Reply.JSON(Alpaca.Trading.ClockResponse.coder)), or: Alpaca.Trading.Failure.refusal)
    }
}

extension AlpacaTradingContracts.API.V3.Clock {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V3.Clock.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var markets: String?
        public var time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(markets: String? = nil, time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.markets = markets
            self.time = time
        }
    }
}

extension AlpacaTradingContracts.API.V3.Clock {
    public enum Reply {}
}

extension AlpacaTradingContracts.API.V3.Clock.Reply {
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

extension AlpacaTradingContracts.API.V3.Clock.Reply.GetHeaders {
    public static var names: [String] { ["X-RateLimit-Limit", "X-RateLimit-Remaining", "X-RateLimit-Reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitReset: values.xRateLimitReset)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitReset: xRateLimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlpacaTradingContracts.API.V3.Clock.Reply.GetHeaders {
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
