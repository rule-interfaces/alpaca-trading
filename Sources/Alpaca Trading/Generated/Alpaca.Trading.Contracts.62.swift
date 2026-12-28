public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2 {
    public struct Options: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2 {
    public var options: Alpaca.Trading.Path.V2.Options { .init(contract: contract) }
}
