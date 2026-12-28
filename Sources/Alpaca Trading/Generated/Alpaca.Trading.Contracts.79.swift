public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2.Wallets {
    public struct Whitelists: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2.Wallets {
    public var whitelists: Alpaca.Trading.Path.V2.Wallets.Whitelists { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Wallets.Whitelists {
    public func list() async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.WhitelistedAddress] { try await self.contract.v2.wallets.whitelists.list() }

    public func create(
        address: String? = nil,
        asset: String? = nil,
        chain: AlpacaTradingContracts.API.V2.Wallets.Whitelists.Request.Create.Chain? = nil,
        travelRuleInfo: Alpaca.Trading.TravelRuleInfo? = nil
    ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.WhitelistedAddress {
        try await self.contract.v2.wallets.whitelists.create(
            AlpacaTradingContracts.API.V2.Wallets.Whitelists.Request.Create(address: address, asset: asset, chain: chain, travelRuleInfo: travelRuleInfo)
        )
    }
}
