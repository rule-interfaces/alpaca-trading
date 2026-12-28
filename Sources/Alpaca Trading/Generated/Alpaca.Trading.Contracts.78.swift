public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2.Wallets.TravelRule {
    public struct Vasps: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2.Wallets.TravelRule {
    public var vasps: Alpaca.Trading.Path.V2.Wallets.TravelRule.Vasps { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Wallets.TravelRule.Vasps {
    public func list(
        q: String? = nil,
        emailDomain: String? = nil,
        chainalysisName: String? = nil,
        fields: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: String? = nil,
        includeSubsidiaryVasps: Bool? = nil
    ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.SearchVASPsResponse {
        try await self.contract.v2.wallets.travelRule.vasps.list(
            AlpacaTradingContracts.API.V2.Wallets.TravelRule.Vasps.Request.ListQuery(
                q: q,
                emailDomain: emailDomain,
                chainalysisName: chainalysisName,
                fields: fields,
                page: page,
                perPage: perPage,
                order: order,
                includeSubsidiaryVasps: includeSubsidiaryVasps
            )
        )
    }
}
