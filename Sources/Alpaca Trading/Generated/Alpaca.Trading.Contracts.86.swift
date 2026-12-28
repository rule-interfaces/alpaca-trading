public import Alpaca_Trading_Types
public import Coder
public import IETF_RFC_9562

extension Alpaca.Trading.Path.V2 {
    public struct Order: Sendable {
        package let contract: AlpacaTradingContracts.API
        package let orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Alpaca.Trading.Path.V2 {
    public func order(_ orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Alpaca.Trading.Path.V2.Order { .init(contract: contract, orderId: orderId) }
}

extension Alpaca.Trading.Path.V2.Order {
    public func get(nested: Bool? = nil) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Order {
        try await self.contract.v2.orders.get(orderId: self.orderId, AlpacaTradingContracts.API.V2.Orders.Request.GetQuery(nested: nested))
    }

    public func replace(
        advancedInstructions: Alpaca.Trading.AdvancedInstructions? = nil,
        clientOrderId: String? = nil,
        limitPrice: String? = nil,
        notional: String? = nil,
        qty: String? = nil,
        stopPrice: String? = nil,
        timeInForce: AlpacaTradingContracts.API.V2.Orders.Request.Replace.TimeInForce? = nil,
        trail: String? = nil
    ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Order {
        try await self.contract.v2.orders.replace(
            orderId: self.orderId,
            AlpacaTradingContracts.API.V2.Orders.Request.Replace(
                advancedInstructions: advancedInstructions,
                clientOrderId: clientOrderId,
                limitPrice: limitPrice,
                notional: notional,
                qty: qty,
                stopPrice: stopPrice,
                timeInForce: timeInForce,
                trail: trail
            )
        )
    }

    public func delete() async throws(Alpaca.Trading.Failure) { try await self.contract.v2.orders.delete(orderId: self.orderId) }
}
