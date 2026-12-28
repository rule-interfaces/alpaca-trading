public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2 {
    public struct Wallets: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2 {
    public var wallets: Alpaca.Trading.Path.V2.Wallets { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Wallets {
    public func get(
        asset: String? = nil,
        chain: AlpacaTradingContracts.API.V2.Wallets.Request.GetQuery.Chain? = nil,
        network: AlpacaTradingContracts.API.V2.Wallets.Request.GetQuery.Network? = nil
    ) async throws(Alpaca.Trading.Failure) -> AlpacaTradingContracts.API.V2.Wallets.Reply.Get {
        try await self.contract.v2.wallets.get(AlpacaTradingContracts.API.V2.Wallets.Request.GetQuery(asset: asset, chain: chain, network: network))
    }
}
