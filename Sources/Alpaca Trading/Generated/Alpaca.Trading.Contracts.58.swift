public import Alpaca_Trading_Types
public import HTTP
public import HTTP_Router_Reply

extension Alpaca.Trading.Path.V2 {
    public struct Clock: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2 {
    public var clock: Alpaca.Trading.Path.V2.Clock { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Clock {
    public func get() async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.LegacyClock { try await self.contract.v2.clock.get().body }

    public func getReply() async throws(Alpaca.Trading.Failure) -> HTTP.Reply.Message<AlpacaTradingContracts.API.V2.Clock.Reply.GetHeaders, Alpaca.Trading.LegacyClock> {
        try await self.contract.v2.clock.get()
    }
}
