public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2 {
    public struct Positions: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2 {
    public var positions: Alpaca.Trading.Path.V2.Positions { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Positions {
    public func list() async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.Position] { try await self.contract.v2.positions.list() }

    public func delete(cancelOrders: Bool? = nil) async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.PositionClosedResponse] {
        try await self.contract.v2.positions.delete(AlpacaTradingContracts.API.V2.Positions.Request.DeleteQuery(cancelOrders: cancelOrders))
    }
}
