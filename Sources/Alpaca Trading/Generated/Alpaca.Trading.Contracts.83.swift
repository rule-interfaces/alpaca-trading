public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2 {
    public struct Watchlists: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2 {
    public var watchlists: Alpaca.Trading.Path.V2.Watchlists { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Watchlists {
    public func list() async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.WatchlistWithoutAsset] { try await self.contract.v2.watchlists.list() }

    public func create(name: String, symbols: [String]? = nil) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Watchlist {
        try await self.contract.v2.watchlists.create(AlpacaTradingContracts.API.V2.Watchlists.Request.Create(name: name, symbols: symbols))
    }
}
