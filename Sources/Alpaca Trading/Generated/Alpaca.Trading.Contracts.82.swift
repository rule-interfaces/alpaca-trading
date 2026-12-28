public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2.Wallets.Whitelist {
    public struct TravelRuleInfo: Sendable {
        package let contract: AlpacaTradingContracts.API
        package let whitelistedAddressId: String
    }
}

extension Alpaca.Trading.Path.V2.Wallets.Whitelist {
    public var travelRuleInfo: Alpaca.Trading.Path.V2.Wallets.Whitelist.TravelRuleInfo { .init(contract: contract, whitelistedAddressId: whitelistedAddressId) }
}

extension Alpaca.Trading.Path.V2.Wallets.Whitelist.TravelRuleInfo {
    public func update(travelRuleInfo: Alpaca.Trading.TravelRuleInfo) async throws(Alpaca.Trading.Failure) {
        try await self.contract.v2.wallets.whitelists.travelRuleInfo.update(
            whitelistedAddressId: self.whitelistedAddressId,
            AlpacaTradingContracts.API.V2.Wallets.Whitelists.TravelRuleInfo.Request.Update(travelRuleInfo: travelRuleInfo)
        )
    }
}
