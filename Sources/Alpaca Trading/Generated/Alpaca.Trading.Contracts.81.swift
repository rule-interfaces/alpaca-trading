public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2.Wallets {
    public struct Whitelist: Sendable {
        package let contract: AlpacaTradingContracts.API
        package let whitelistedAddressId: String
    }
}

extension Alpaca.Trading.Path.V2.Wallets {
    public func whitelist(_ whitelistedAddressId: String) -> Alpaca.Trading.Path.V2.Wallets.Whitelist { .init(contract: contract, whitelistedAddressId: whitelistedAddressId) }
}

extension Alpaca.Trading.Path.V2.Wallets.Whitelist {
    public func delete() async throws(Alpaca.Trading.Failure) { try await self.contract.v2.wallets.whitelists.delete(whitelistedAddressId: self.whitelistedAddressId) }
}
