public import Alpaca_Trading_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AlpacaTradingContracts.API.V2.Tokenization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RequestsByClientRequestId: RequestsByClientRequestId.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AlpacaTradingContracts.API.V2.Tokenization.RequestsByClientRequestId.Request.GetQuery) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.TokenizationRequest
        }
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization.RequestsByClientRequestId: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Tokenization.RequestsByClientRequestId.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/tokenization/requests:by_client_request_id"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.Tokenization.RequestsByClientRequestId.Request.GetQuery.self)
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization.RequestsByClientRequestId {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.Tokenization.RequestsByClientRequestId.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var clientRequestId: String

        public init(clientRequestId: String) {
            self.clientRequestId = clientRequestId
        }
    }
}
