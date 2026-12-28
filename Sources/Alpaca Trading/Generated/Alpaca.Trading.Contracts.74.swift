public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2.Wallets {
    public struct Fees: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2.Wallets {
    public var fees: Alpaca.Trading.Path.V2.Wallets.Fees { .init(contract: contract) }
}
