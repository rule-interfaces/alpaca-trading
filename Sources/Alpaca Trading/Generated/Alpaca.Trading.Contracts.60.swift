public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2.CorporateActions {
    public struct Announcements: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2.CorporateActions {
    public var announcements: Alpaca.Trading.Path.V2.CorporateActions.Announcements { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.CorporateActions.Announcements {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        caTypes: Alpaca.Trading.Joined<AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request.ListQuery.CaTypes>,
        since: String,
        until: String,
        symbol: String? = nil,
        cusip: String? = nil,
        dateType: AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request.ListQuery.DateType? = nil
    ) async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.CorporateAnnouncement] {
        try await self.contract.v2.corporateActions.announcements.list(
            AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request.ListQuery(caTypes: caTypes, since: since, until: until, symbol: symbol, cusip: cusip, dateType: dateType)
        )
    }
}
