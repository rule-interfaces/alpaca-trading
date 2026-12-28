public import Alpaca_Trading_Types

extension Alpaca.Trading.Path {
    public struct V2: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path {
    public var v2: Alpaca.Trading.Path.V2 { .init(contract: contract) }
}
