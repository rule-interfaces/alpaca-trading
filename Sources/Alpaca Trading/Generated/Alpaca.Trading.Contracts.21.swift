public import Alpaca_Trading_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AlpacaTradingContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Positions: Positions.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.Position]
            func delete(_ query: AlpacaTradingContracts.API.V2.Positions.Request.DeleteQuery) async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.PositionClosedResponse]
            func get(symbolOrAssetId: String) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Position
            func delete(symbolOrAssetId: String, _ query: AlpacaTradingContracts.API.V2.Positions.Request.DeleteSymbolOrAssetIdQuery) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Order
            func exercise(symbolOrAssetId: String) async throws(Alpaca.Trading.Failure)
            func doNotExercise(symbolOrAssetId: String) async throws(Alpaca.Trading.Failure)
        }
    }
}

extension AlpacaTradingContracts.API.V2.Positions: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Positions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/positions"
    }
}

extension AlpacaTradingContracts.API.V2.Positions.DeleteQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/positions"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.Positions.Request.DeleteQuery.self)
    }
}

extension AlpacaTradingContracts.API.V2.Positions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/positions"
        \.symbolOrAssetId
    }
}

extension AlpacaTradingContracts.API.V2.Positions.DeleteSymbolOrAssetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/positions"
        \.symbolOrAssetId
        HTTP.Query.form(AlpacaTradingContracts.API.V2.Positions.Request.DeleteSymbolOrAssetIdQuery.self)
    }
}

extension AlpacaTradingContracts.API.V2.Positions.Exercise: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/positions"
        \.symbolOrAssetId
        "exercise"
    }
}

extension AlpacaTradingContracts.API.V2.Positions.DoNotExercise: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/positions"
        \.symbolOrAssetId
        "do-not-exercise"
    }
}

extension AlpacaTradingContracts.API.V2.Positions {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.Positions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var cancelOrders: Bool?

        public init(cancelOrders: Bool? = nil) {
            self.cancelOrders = cancelOrders
        }
    }
}

extension AlpacaTradingContracts.API.V2.Positions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteSymbolOrAssetIdQuery: Hashable, Sendable, Form.Coded {
        public var qty: Double?
        public var percentage: Double?

        public init(qty: Double? = nil, percentage: Double? = nil) {
            self.qty = qty
            self.percentage = percentage
        }
    }
}
