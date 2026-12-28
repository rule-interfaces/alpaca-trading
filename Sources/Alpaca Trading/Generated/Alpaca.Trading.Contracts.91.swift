public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V3 {
    public struct Calendar: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V3 {
    public var calendar: Alpaca.Trading.Path.V3.Calendar { .init(contract: contract) }
}
