public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2 {
    public struct CorporateActions: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2 {
    public var corporateActions: Alpaca.Trading.Path.V2.CorporateActions { .init(contract: contract) }
}
