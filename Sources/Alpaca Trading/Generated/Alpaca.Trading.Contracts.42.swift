public import Alpaca_Trading_Types

extension Alpaca.Trading.Path {
    public struct V1: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path {
    public var v1: Alpaca.Trading.Path.V1 { .init(contract: contract) }
}
