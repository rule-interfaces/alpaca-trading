public import Alpaca_Trading_Types
public import Coder
public import IETF_RFC_3339

extension Alpaca.Trading.Path.V2 {
    public struct Orders: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2 {
    public var orders: Alpaca.Trading.Path.V2.Orders { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Orders {
    public func list(
        status: AlpacaTradingContracts.API.V2.Orders.Request.ListQuery.Status? = nil,
        limit: Int64? = nil,
        after: String? = nil,
        until: String? = nil,
        direction: AlpacaTradingContracts.API.V2.Orders.Request.ListQuery.Direction? = nil,
        nested: Bool? = nil,
        symbols: String? = nil,
        side: String? = nil,
        assetClass: [AlpacaTradingContracts.API.V2.Orders.Request.ListQuery.AssetClass]? = nil,
        beforeOrderId: String? = nil,
        afterOrderId: String? = nil
    ) async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.Order] {
        try await self.contract.v2.orders.list(
            AlpacaTradingContracts.API.V2.Orders.Request.ListQuery(
                status: status,
                limit: limit,
                after: after,
                until: until,
                direction: direction,
                nested: nested,
                symbols: symbols,
                side: side,
                assetClass: assetClass,
                beforeOrderId: beforeOrderId,
                afterOrderId: afterOrderId
            )
        )
    }

    public func create(
        timeInForce: AlpacaTradingContracts.API.V2.Orders.Request.Create.TimeInForce,
        type: AlpacaTradingContracts.API.V2.Orders.Request.Create.TypeValue,
        advancedInstructions: Alpaca.Trading.AdvancedInstructions? = nil,
        clientOrderId: String? = nil,
        eventOutcome: AlpacaTradingContracts.API.V2.Orders.Request.Create.EventOutcome? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        extendedHours: Bool? = nil,
        legs: [Alpaca.Trading.MLegOrderLeg]? = nil,
        limitPrice: String? = nil,
        notional: String? = nil,
        orderClass: AlpacaTradingContracts.API.V2.Orders.Request.Create.OrderClass? = nil,
        positionIntent: AlpacaTradingContracts.API.V2.Orders.Request.Create.PositionIntent? = nil,
        qty: String? = nil,
        side: AlpacaTradingContracts.API.V2.Orders.Request.Create.Side? = nil,
        stopLoss: AlpacaTradingContracts.API.V2.Orders.Request.Create.StopLoss? = nil,
        stopPrice: String? = nil,
        symbol: String? = nil,
        takeProfit: AlpacaTradingContracts.API.V2.Orders.Request.Create.TakeProfit? = nil,
        trailPercent: String? = nil,
        trailPrice: String? = nil
    ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Order {
        try await self.contract.v2.orders.create(
            AlpacaTradingContracts.API.V2.Orders.Request.Create(
                timeInForce: timeInForce,
                type: type,
                advancedInstructions: advancedInstructions,
                clientOrderId: clientOrderId,
                eventOutcome: eventOutcome,
                expiresAt: expiresAt,
                extendedHours: extendedHours,
                legs: legs,
                limitPrice: limitPrice,
                notional: notional,
                orderClass: orderClass,
                positionIntent: positionIntent,
                qty: qty,
                side: side,
                stopLoss: stopLoss,
                stopPrice: stopPrice,
                symbol: symbol,
                takeProfit: takeProfit,
                trailPercent: trailPercent,
                trailPrice: trailPrice
            )
        )
    }

    public func delete() async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.CanceledOrderResponse] { try await self.contract.v2.orders.delete() }
}
