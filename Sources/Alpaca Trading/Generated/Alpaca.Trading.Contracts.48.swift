public import Alpaca_Trading_Types
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import IETF_RFC_3339

extension Alpaca.Trading.Path.V2beta1.Events {
    public struct Activities: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2beta1.Events {
    public var activities: Alpaca.Trading.Path.V2beta1.Events.Activities { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2beta1.Events.Activities {
    public func subscribe(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sinceId: String? = nil,
        untilId: String? = nil
    ) async throws(Alpaca.Trading.Failure) -> HTTP.Stream<Alpaca.Trading.ActivityEvent, Alpaca.Trading.Failure> {
        try await self.contract.v2beta1.events.activities.subscribe(
            AlpacaTradingContracts.API.V2beta1.Events.Activities.Request.SubscribeQuery(since: since, until: until, sinceId: sinceId, untilId: untilId)
        )
    }
}
