public import Alpaca_Trading_Types

extension Alpaca.Trading {
    public struct Path: Sendable {
        package let contract: AlpacaTradingContracts.API

        public init(_ api: AlpacaTradingContracts.API) { contract = api }
    }
}
