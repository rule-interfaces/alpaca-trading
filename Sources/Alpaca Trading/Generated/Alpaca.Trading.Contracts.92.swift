public import Alpaca_Trading_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Alpaca.Trading.Path.V3 {
    public struct Clock: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V3 {
    public var clock: Alpaca.Trading.Path.V3.Clock { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V3.Clock {
    public func get(markets: String? = nil, time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.ClockResponse {
        try await self.contract.v3.clock.get(AlpacaTradingContracts.API.V3.Clock.Request.GetQuery(markets: markets, time: time)).body
    }

    public func getReply(
        markets: String? = nil,
        time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Alpaca.Trading.Failure) -> HTTP.Reply.Message<AlpacaTradingContracts.API.V3.Clock.Reply.GetHeaders, Alpaca.Trading.ClockResponse> {
        try await self.contract.v3.clock.get(AlpacaTradingContracts.API.V3.Clock.Request.GetQuery(markets: markets, time: time))
    }
}
