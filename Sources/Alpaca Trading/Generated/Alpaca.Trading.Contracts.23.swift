public import Alpaca_Trading_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562

extension AlpacaTradingContracts.API.V2.Tokenization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Requests: Requests.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery) async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.TokenizationRequest]
            func get(tokenizationRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.TokenizationRequest
        }
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Requests: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Tokenization.Requests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/tokenization/requests"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.self)
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Requests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/tokenization/requests"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Requests {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.Tokenization.Requests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.TypeValue?
        public var status: AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.Status?
        public var underlyingSymbol: String?
        public var issuer: AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.Issuer?
        public var network: AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.Network?
        public var after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            type: AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.TypeValue? = nil,
            status: AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.Status? = nil,
            underlyingSymbol: String? = nil,
            issuer: AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.Issuer? = nil,
            network: AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.Network? = nil,
            after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.type = type
            self.status = status
            self.underlyingSymbol = underlyingSymbol
            self.issuer = issuer
            self.network = network
            self.after = after
            self.before = before
        }
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.Issuer {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.Network {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mint
        case redeem
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case rejected
        case completed
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery {
    public enum Issuer: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case binance
        case bitget
        case coinbase
        case ondo
        case robinhood
        case st0x
        case xstocks
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case arbitrum
        case base
        case binance
        case cronos
        case ethereum
        case hypercore
        case hyperevm
        case mantle
        case robinhood
        case solana
        case ton
        case tron
    }
}
