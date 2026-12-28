public import Alpaca_Trading_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension AlpacaTradingContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locates: Locates.Interface, Sendable {
        public protocol Interface {
            var quotes: AlpacaTradingContracts.API.V1.Locates.Quotes { get }
            func list(_ query: AlpacaTradingContracts.API.V1.Locates.Request.ListQuery) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.ListLocatesResponse
            func create(
                _ headers: AlpacaTradingContracts.API.V1.Locates.Request.CreateHeaders,
                _ request: AlpacaTradingContracts.API.V1.Locates.Request.Create
            ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Locate
            func get(locateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Locate
        }
    }
}

extension AlpacaTradingContracts.API.V1.Locates: HTTP.Interface {}

extension AlpacaTradingContracts.API.V1.Locates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/locates"
        HTTP.Query.form(AlpacaTradingContracts.API.V1.Locates.Request.ListQuery.self)
    }
}

extension AlpacaTradingContracts.API.V1.Locates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/locates"
        HTTP.Header.record(AlpacaTradingContracts.API.V1.Locates.Request.CreateHeaders.self)
        HTTP.Body.json(AlpacaTradingContracts.API.V1.Locates.Request.Create.self)
    }
}

extension AlpacaTradingContracts.API.V1.Locates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/locates/quotes")
        "v1/locates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension AlpacaTradingContracts.API.V1.Locates {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V1.Locates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageToken: String?
        public var limit: Int64?
        public var status: AlpacaTradingContracts.API.V1.Locates.Request.ListQuery.Status?
        public var symbol: String?
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            pageToken: String? = nil,
            limit: Int64? = nil,
            status: AlpacaTradingContracts.API.V1.Locates.Request.ListQuery.Status? = nil,
            symbol: String? = nil,
            start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.pageToken = pageToken
            self.limit = limit
            self.status = status
            self.symbol = symbol
            self.start = start
            self.end = end
        }
    }
}

extension AlpacaTradingContracts.API.V1.Locates.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AlpacaTradingContracts.API.V1.Locates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var qty: Int64
        public var symbol: String
        public var allOrNone: Bool?
        public var limitPrice: String?

        public init(qty: Int64, symbol: String, allOrNone: Bool? = nil, limitPrice: String? = nil) {
            self.qty = qty
            self.symbol = symbol
            self.allOrNone = allOrNone
            self.limitPrice = limitPrice
        }
    }
}

extension AlpacaTradingContracts.API.V1.Locates.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V1.Locates.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case expired
        case rejected
    }
}

extension AlpacaTradingContracts.API.V1.Locates.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlpacaTradingContracts.API.V1.Locates.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
