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

extension AlpacaTradingContracts.API.V1.Locates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Quotes: Quotes.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AlpacaTradingContracts.API.V1.Locates.Quotes.Request.GetQuery) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.ListLocateQuotesResponse
        }
    }
}

extension AlpacaTradingContracts.API.V1.Locates.Quotes: HTTP.Interface {}

extension AlpacaTradingContracts.API.V1.Locates.Quotes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/locates/quotes"
        HTTP.Query.form(AlpacaTradingContracts.API.V1.Locates.Quotes.Request.GetQuery.self)
    }
}

extension AlpacaTradingContracts.API.V1.Locates.Quotes {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V1.Locates.Quotes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var symbols: String

        public init(symbols: String) {
            self.symbols = symbols
        }
    }
}
