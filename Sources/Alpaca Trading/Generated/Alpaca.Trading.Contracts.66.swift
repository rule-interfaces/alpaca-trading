public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2 {
    public struct OrdersByClientOrderId: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2 {
    public var ordersByClientOrderId: Alpaca.Trading.Path.V2.OrdersByClientOrderId { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.OrdersByClientOrderId {
    public func get(clientOrderId: String) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Order {
        try await self.contract.v2.ordersByClientOrderId.get(AlpacaTradingContracts.API.V2.OrdersByClientOrderId.Request.GetQuery(clientOrderId: clientOrderId))
    }
}
