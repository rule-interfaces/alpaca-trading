public import Alpaca_Trading_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Alpaca.Trading.Path.V2 {
    public struct Calendar: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2 {
    public var calendar: Alpaca.Trading.Path.V2.Calendar { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Calendar {
    public func list(
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateType: AlpacaTradingContracts.API.V2.Calendar.Request.ListQuery.DateType? = nil
    ) async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.LegacyCalendarDay] {
        try await self.contract.v2.calendar.list(AlpacaTradingContracts.API.V2.Calendar.Request.ListQuery(start: start, end: end, dateType: dateType)).body
    }

    public func listReply(
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateType: AlpacaTradingContracts.API.V2.Calendar.Request.ListQuery.DateType? = nil
    ) async throws(Alpaca.Trading.Failure) -> HTTP.Reply.Message<AlpacaTradingContracts.API.V2.Calendar.Reply.ListHeaders, [Alpaca.Trading.LegacyCalendarDay]> {
        try await self.contract.v2.calendar.list(AlpacaTradingContracts.API.V2.Calendar.Request.ListQuery(start: start, end: end, dateType: dateType))
    }
}
