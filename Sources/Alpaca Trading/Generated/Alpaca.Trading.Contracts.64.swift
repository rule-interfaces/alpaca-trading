public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2.Options {
    public struct Contract: Sendable {
        package let contract: AlpacaTradingContracts.API
        package let symbolOrId: String
    }
}

extension Alpaca.Trading.Path.V2.Options {
    public func contract(_ symbolOrId: String) -> Alpaca.Trading.Path.V2.Options.Contract { .init(contract: contract, symbolOrId: symbolOrId) }
}

extension Alpaca.Trading.Path.V2.Options.Contract {
    public func get() async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.OptionContract { try await self.contract.v2.options.contracts.get(symbolOrId: self.symbolOrId) }
}
