public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2 {
    public struct Account: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2 {
    public var account: Alpaca.Trading.Path.V2.Account { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Account {
    public func get() async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Account { try await self.contract.v2.account.get() }
}
