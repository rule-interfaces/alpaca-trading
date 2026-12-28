public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2.Wallets {
    public struct TravelRule: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2.Wallets {
    public var travelRule: Alpaca.Trading.Path.V2.Wallets.TravelRule { .init(contract: contract) }
}
