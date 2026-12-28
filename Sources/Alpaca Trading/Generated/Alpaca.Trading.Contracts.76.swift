public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2.Wallets {
    public struct Transfers: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2.Wallets {
    public var transfers: Alpaca.Trading.Path.V2.Wallets.Transfers { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Wallets.Transfers {
    public func list() async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.CryptoTransfer] { try await self.contract.v2.wallets.transfers.list() }
}
