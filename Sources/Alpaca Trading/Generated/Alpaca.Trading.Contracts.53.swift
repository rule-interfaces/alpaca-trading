public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2.Account {
    public struct Portfolio: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2.Account {
    public var portfolio: Alpaca.Trading.Path.V2.Account.Portfolio { .init(contract: contract) }
}
