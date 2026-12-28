public import Alpaca_Trading_Types
public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension AlpacaTradingContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watchlists: Watchlists.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.WatchlistWithoutAsset]
            func create(_ request: AlpacaTradingContracts.API.V2.Watchlists.Request.Create) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Watchlist
            func get(watchlistId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Watchlist
            func add(
                watchlistId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: AlpacaTradingContracts.API.V2.Watchlists.Request.Add
            ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Watchlist
            func update(
                watchlistId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: AlpacaTradingContracts.API.V2.Watchlists.Request.Update
            ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Watchlist
            func delete(watchlistId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Alpaca.Trading.Failure)
            func delete(watchlistId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, symbol: String) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Watchlist
        }
    }
}

extension AlpacaTradingContracts.API.V2.Watchlists: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Watchlists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/watchlists"
    }
}

extension AlpacaTradingContracts.API.V2.Watchlists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/watchlists"
        HTTP.Body.json(AlpacaTradingContracts.API.V2.Watchlists.Request.Create.self)
    }
}

extension AlpacaTradingContracts.API.V2.Watchlists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/watchlists"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension AlpacaTradingContracts.API.V2.Watchlists.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/watchlists"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(AlpacaTradingContracts.API.V2.Watchlists.Request.Add.self)
    }
}

extension AlpacaTradingContracts.API.V2.Watchlists.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/watchlists"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(AlpacaTradingContracts.API.V2.Watchlists.Request.Update.self)
    }
}

extension AlpacaTradingContracts.API.V2.Watchlists.DeleteWatchlistId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/watchlists"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension AlpacaTradingContracts.API.V2.Watchlists.DeleteWatchlistIdSymbol: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/watchlists"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        \.symbol
    }
}

extension AlpacaTradingContracts.API.V2.Watchlists {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.Watchlists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var symbols: [String]?

        public init(name: String, symbols: [String]? = nil) {
            self.name = name
            self.symbols = symbols
        }
    }
}

extension AlpacaTradingContracts.API.V2.Watchlists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var symbol: String?

        public init(symbol: String? = nil) {
            self.symbol = symbol
        }
    }
}

extension AlpacaTradingContracts.API.V2.Watchlists.Request {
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
