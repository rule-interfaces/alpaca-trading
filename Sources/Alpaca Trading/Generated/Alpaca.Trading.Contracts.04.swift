public import Alpaca_Trading_Types
public import Async_Sequence
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import HTTP_Router_Stream
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface

extension AlpacaTradingContracts.API.V2beta1.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activities: Activities.Interface, Sendable {
        public protocol Interface {
            func subscribe(
                _ query: AlpacaTradingContracts.API.V2beta1.Events.Activities.Request.SubscribeQuery
            ) async throws(Alpaca.Trading.Failure) -> Async.Sequence.Witness<Alpaca.Trading.ActivityEvent, Alpaca.Trading.Failure>
        }
    }
}

extension AlpacaTradingContracts.API.V2beta1.Events.Activities: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2beta1.Events.Activities.Subscribe: HTTP.Streaming {
    public typealias Part = Alpaca.Trading.ActivityEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2beta1/events/activities"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Query.form(AlpacaTradingContracts.API.V2beta1.Events.Activities.Request.SubscribeQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events) }
}

extension AlpacaTradingContracts.API.V2beta1.Events.Activities {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2beta1.Events.Activities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SubscribeQuery: Hashable, Sendable, Form.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sinceId: String?
        public var untilId: String?

        public init(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, sinceId: String? = nil, untilId: String? = nil) {
            self.since = since
            self.until = until
            self.sinceId = sinceId
            self.untilId = untilId
        }
    }
}
