public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2beta1 {
    public struct Events: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2beta1 {
    public var events: Alpaca.Trading.Path.V2beta1.Events { .init(contract: contract) }
}
