public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2 {
    public struct WatchlistsByName: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2 {
    public var watchlistsByName: Alpaca.Trading.Path.V2.WatchlistsByName { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.WatchlistsByName {
    public func get(name: String) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Watchlist {
        try await self.contract.v2.watchlistsByName.get(AlpacaTradingContracts.API.V2.WatchlistsByName.Request.GetQuery(name: name))
    }

    public func add(name: String, symbol: String? = nil) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Watchlist {
        try await self.contract.v2.watchlistsByName.add(
            AlpacaTradingContracts.API.V2.WatchlistsByName.Request.AddQuery(name: name),
            AlpacaTradingContracts.API.V2.WatchlistsByName.Request.Add(symbol: symbol)
        )
    }

    public func update(
        _ query: AlpacaTradingContracts.API.V2.WatchlistsByName.Request.UpdateQuery,
        _ request: AlpacaTradingContracts.API.V2.WatchlistsByName.Request.Update
    ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Watchlist {
        try await self.contract.v2.watchlistsByName.update(query, request)
    }

    public func delete(name: String) async throws(Alpaca.Trading.Failure) {
        try await self.contract.v2.watchlistsByName.delete(AlpacaTradingContracts.API.V2.WatchlistsByName.Request.DeleteQuery(name: name))
    }
}
