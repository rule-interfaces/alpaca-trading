public import Alpaca_Trading_Types

extension Alpaca.Trading.Path {
    public struct V3: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path {
    public var v3: Alpaca.Trading.Path.V3 { .init(contract: contract) }
}
