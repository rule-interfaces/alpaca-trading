public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2 {
    public struct Assets: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2 {
    public var assets: Alpaca.Trading.Path.V2.Assets { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Assets {
    public func list(
        status: String? = nil,
        assetClass: String? = nil,
        exchange: String? = nil,
        attributes: Alpaca.Trading.Joined<AlpacaTradingContracts.API.V2.Assets.Request.ListQuery.Attributes>? = nil
    ) async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.Asset] {
        try await self.contract.v2.assets.list(AlpacaTradingContracts.API.V2.Assets.Request.ListQuery(status: status, assetClass: assetClass, exchange: exchange, attributes: attributes))
    }
}
