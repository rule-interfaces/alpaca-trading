public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V1.Locates {
    public struct Quotes: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V1.Locates {
    public var quotes: Alpaca.Trading.Path.V1.Locates.Quotes { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V1.Locates.Quotes {
    public func get(symbols: String) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.ListLocateQuotesResponse {
        try await self.contract.v1.locates.quotes.get(AlpacaTradingContracts.API.V1.Locates.Quotes.Request.GetQuery(symbols: symbols))
    }
}
