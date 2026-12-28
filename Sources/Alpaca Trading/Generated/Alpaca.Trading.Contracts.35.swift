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
public import JSON_Macros

extension AlpacaTradingContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WatchlistsByName: WatchlistsByName.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AlpacaTradingContracts.API.V2.WatchlistsByName.Request.GetQuery) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Watchlist
            func add(
                _ query: AlpacaTradingContracts.API.V2.WatchlistsByName.Request.AddQuery,
                _ request: AlpacaTradingContracts.API.V2.WatchlistsByName.Request.Add
            ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Watchlist
            func update(
                _ query: AlpacaTradingContracts.API.V2.WatchlistsByName.Request.UpdateQuery,
                _ request: AlpacaTradingContracts.API.V2.WatchlistsByName.Request.Update
            ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Watchlist
            func delete(_ query: AlpacaTradingContracts.API.V2.WatchlistsByName.Request.DeleteQuery) async throws(Alpaca.Trading.Failure)
        }
    }
}

extension AlpacaTradingContracts.API.V2.WatchlistsByName: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.WatchlistsByName.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/watchlists:by_name"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.WatchlistsByName.Request.GetQuery.self)
    }
}

extension AlpacaTradingContracts.API.V2.WatchlistsByName.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/watchlists:by_name"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.WatchlistsByName.Request.AddQuery.self)
        HTTP.Body.json(AlpacaTradingContracts.API.V2.WatchlistsByName.Request.Add.self)
    }
}

extension AlpacaTradingContracts.API.V2.WatchlistsByName.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/watchlists:by_name"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.WatchlistsByName.Request.UpdateQuery.self)
        HTTP.Body.json(AlpacaTradingContracts.API.V2.WatchlistsByName.Request.Update.self)
    }
}

extension AlpacaTradingContracts.API.V2.WatchlistsByName.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/watchlists:by_name"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.WatchlistsByName.Request.DeleteQuery.self)
    }
}

extension AlpacaTradingContracts.API.V2.WatchlistsByName {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.WatchlistsByName.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension AlpacaTradingContracts.API.V2.WatchlistsByName.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddQuery: Hashable, Sendable, Form.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension AlpacaTradingContracts.API.V2.WatchlistsByName.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var symbol: String?

        public init(symbol: String? = nil) {
            self.symbol = symbol
        }
    }
}

extension AlpacaTradingContracts.API.V2.WatchlistsByName.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension AlpacaTradingContracts.API.V2.WatchlistsByName.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var symbols: [String]?

        public init(name: String? = nil, symbols: [String]? = nil) {
            self.name = name
            self.symbols = symbols
        }
    }
}

extension AlpacaTradingContracts.API.V2.WatchlistsByName.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
