public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2 {
    public struct Tokenization: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2 {
    public var tokenization: Alpaca.Trading.Path.V2.Tokenization { .init(contract: contract) }
}
