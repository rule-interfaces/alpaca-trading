public import Alpaca_Trading_Types

extension Alpaca.Trading.Path {
    public struct V2beta1: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path {
    public var v2beta1: Alpaca.Trading.Path.V2beta1 { .init(contract: contract) }
}
