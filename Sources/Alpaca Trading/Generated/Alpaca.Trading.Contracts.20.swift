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

extension AlpacaTradingContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrdersByClientOrderId: OrdersByClientOrderId.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AlpacaTradingContracts.API.V2.OrdersByClientOrderId.Request.GetQuery) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Order
        }
    }
}

extension AlpacaTradingContracts.API.V2.OrdersByClientOrderId: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.OrdersByClientOrderId.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/orders:by_client_order_id"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.OrdersByClientOrderId.Request.GetQuery.self)
    }
}

extension AlpacaTradingContracts.API.V2.OrdersByClientOrderId {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.OrdersByClientOrderId.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var clientOrderId: String

        public init(clientOrderId: String) {
            self.clientOrderId = clientOrderId
        }
    }
}
