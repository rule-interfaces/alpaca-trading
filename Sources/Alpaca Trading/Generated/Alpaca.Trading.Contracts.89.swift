public import Alpaca_Trading_Types
public import Coder
public import IETF_RFC_9562

extension Alpaca.Trading.Path.V2 {
    public struct WatchlistSymbol: Sendable {
        package let contract: AlpacaTradingContracts.API
        package let watchlistId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let symbol: String
    }
}

extension Alpaca.Trading.Path.V2 {
    public func watchlistSymbol(_ watchlistId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ symbol: String) -> Alpaca.Trading.Path.V2.WatchlistSymbol {
        .init(contract: contract, watchlistId: watchlistId, symbol: symbol)
    }
}

extension Alpaca.Trading.Path.V2.WatchlistSymbol {
    public func delete() async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Watchlist { try await self.contract.v2.watchlists.delete(watchlistId: self.watchlistId, symbol: self.symbol) }
}
