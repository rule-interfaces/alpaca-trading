public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2.Wallets.Fees {
    public struct Estimate: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2.Wallets.Fees {
    public var estimate: Alpaca.Trading.Path.V2.Wallets.Fees.Estimate { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Wallets.Fees.Estimate {
    public func get(
        asset: String? = nil,
        fromAddress: String? = nil,
        toAddress: String? = nil,
        amount: String? = nil
    ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.WalletFeeEstimateResponse {
        try await self.contract.v2.wallets.fees.estimate.get(
            AlpacaTradingContracts.API.V2.Wallets.Fees.Estimate.Request.GetQuery(asset: asset, fromAddress: fromAddress, toAddress: toAddress, amount: amount)
        )
    }
}
