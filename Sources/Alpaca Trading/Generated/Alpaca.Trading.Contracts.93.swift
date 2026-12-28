public import Alpaca_Trading_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Alpaca.Trading.Path.V3 {
    public struct Market: Sendable {
        package let contract: AlpacaTradingContracts.API
        package let market: String
    }
}

extension Alpaca.Trading.Path.V3 {
    public func market(_ market: String) -> Alpaca.Trading.Path.V3.Market { .init(contract: contract, market: market) }
}

extension Alpaca.Trading.Path.V3.Market {
    public func get(
        start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        timezone: String? = nil
    ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.CalendarResponse {
        try await self.contract.v3.calendar.get(market: self.market, AlpacaTradingContracts.API.V3.Calendar.Request.GetQuery(start: start, end: end, timezone: timezone)).body
    }

    public func getReply(
        start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        timezone: String? = nil
    ) async throws(Alpaca.Trading.Failure) -> HTTP.Reply.Message<AlpacaTradingContracts.API.V3.Calendar.Reply.GetHeaders, Alpaca.Trading.CalendarResponse> {
        try await self.contract.v3.calendar.get(market: self.market, AlpacaTradingContracts.API.V3.Calendar.Request.GetQuery(start: start, end: end, timezone: timezone))
    }
}
