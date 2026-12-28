public import Alpaca_Trading_Types
public import Coder
public import IETF_RFC_9562

extension Alpaca.Trading.Path.V2 {
    public struct Watchlist: Sendable {
        package let contract: AlpacaTradingContracts.API
        package let watchlistId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Alpaca.Trading.Path.V2 {
    public func watchlist(_ watchlistId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Alpaca.Trading.Path.V2.Watchlist { .init(contract: contract, watchlistId: watchlistId) }
}

extension Alpaca.Trading.Path.V2.Watchlist {
    public func get() async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Watchlist { try await self.contract.v2.watchlists.get(watchlistId: self.watchlistId) }

    public func add(symbol: String? = nil) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Watchlist {
        try await self.contract.v2.watchlists.add(watchlistId: self.watchlistId, AlpacaTradingContracts.API.V2.Watchlists.Request.Add(symbol: symbol))
    }

    public func update(name: String? = nil, symbols: [String]? = nil) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Watchlist {
        try await self.contract.v2.watchlists.update(watchlistId: self.watchlistId, AlpacaTradingContracts.API.V2.Watchlists.Request.Update(name: name, symbols: symbols))
    }

    public func delete() async throws(Alpaca.Trading.Failure) { try await self.contract.v2.watchlists.delete(watchlistId: self.watchlistId) }
}
