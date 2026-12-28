public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2 {
    public struct Position: Sendable {
        package let contract: AlpacaTradingContracts.API
        package let symbolOrAssetId: String
    }
}

extension Alpaca.Trading.Path.V2 {
    public func position(_ symbolOrAssetId: String) -> Alpaca.Trading.Path.V2.Position { .init(contract: contract, symbolOrAssetId: symbolOrAssetId) }
}

extension Alpaca.Trading.Path.V2.Position {
    public func get() async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Position { try await self.contract.v2.positions.get(symbolOrAssetId: self.symbolOrAssetId) }

    public func delete(qty: Double? = nil, percentage: Double? = nil) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Order {
        try await self.contract.v2.positions.delete(symbolOrAssetId: self.symbolOrAssetId, AlpacaTradingContracts.API.V2.Positions.Request.DeleteSymbolOrAssetIdQuery(qty: qty, percentage: percentage))
    }

    public func exercise() async throws(Alpaca.Trading.Failure) { try await self.contract.v2.positions.exercise(symbolOrAssetId: self.symbolOrAssetId) }

    public func doNotExercise() async throws(Alpaca.Trading.Failure) { try await self.contract.v2.positions.doNotExercise(symbolOrAssetId: self.symbolOrAssetId) }
}
