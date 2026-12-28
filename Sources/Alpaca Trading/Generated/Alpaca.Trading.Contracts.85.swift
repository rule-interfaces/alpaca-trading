public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2 {
    public struct Asset: Sendable {
        package let contract: AlpacaTradingContracts.API
        package let symbolOrAssetId: String
    }
}

extension Alpaca.Trading.Path.V2 {
    public func asset(_ symbolOrAssetId: String) -> Alpaca.Trading.Path.V2.Asset { .init(contract: contract, symbolOrAssetId: symbolOrAssetId) }
}

extension Alpaca.Trading.Path.V2.Asset {
    public func get() async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Asset { try await self.contract.v2.assets.get(symbolOrAssetId: self.symbolOrAssetId) }
}
