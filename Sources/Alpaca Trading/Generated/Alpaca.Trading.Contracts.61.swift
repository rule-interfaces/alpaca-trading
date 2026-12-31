public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2.CorporateActions {
    public struct Announcement: Sendable {
        package let contract: AlpacaTradingContracts.API
        package let id: String
    }
}

extension Alpaca.Trading.Path.V2.CorporateActions {
    public func announcement(_ id: String) -> Alpaca.Trading.Path.V2.CorporateActions.Announcement { .init(contract: contract, id: id) }
}

extension Alpaca.Trading.Path.V2.CorporateActions.Announcement {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.CorporateAnnouncement { try await self.contract.v2.corporateActions.announcements.get(id: self.id) }
}
