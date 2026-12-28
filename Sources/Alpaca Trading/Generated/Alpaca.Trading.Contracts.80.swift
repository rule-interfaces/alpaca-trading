public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2.Wallets {
    public struct Transfer: Sendable {
        package let contract: AlpacaTradingContracts.API
        package let transferId: String
    }
}

extension Alpaca.Trading.Path.V2.Wallets {
    public func transfer(_ transferId: String) -> Alpaca.Trading.Path.V2.Wallets.Transfer { .init(contract: contract, transferId: transferId) }
}

extension Alpaca.Trading.Path.V2.Wallets.Transfer {
    public func get() async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.CryptoTransfer { try await self.contract.v2.wallets.transfers.get(transferId: self.transferId) }
}
