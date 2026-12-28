public import Alpaca_Trading_Types
public import Coder
public import IETF_RFC_3339

extension Alpaca.Trading.Path.V2.Options {
    public struct Contracts: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2.Options {
    public var contracts: Alpaca.Trading.Path.V2.Options.Contracts { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Options.Contracts {
    public func list(
        underlyingSymbols: String? = nil,
        showDeliverables: Bool? = nil,
        status: AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery.Status? = nil,
        expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        expirationDateGte: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        expirationDateLte: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        rootSymbol: String? = nil,
        type: AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery.TypeValue? = nil,
        style: AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery.Style? = nil,
        strikePriceGte: Double? = nil,
        strikePriceLte: Double? = nil,
        pageToken: String? = nil,
        limit: Int64? = nil,
        ppind: Bool? = nil
    ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.OptionContractsResponse {
        try await self.contract.v2.options.contracts.list(
            AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery(
                underlyingSymbols: underlyingSymbols,
                showDeliverables: showDeliverables,
                status: status,
                expirationDate: expirationDate,
                expirationDateGte: expirationDateGte,
                expirationDateLte: expirationDateLte,
                rootSymbol: rootSymbol,
                type: type,
                style: style,
                strikePriceGte: strikePriceGte,
                strikePriceLte: strikePriceLte,
                pageToken: pageToken,
                limit: limit,
                ppind: ppind
            )
        )
    }
}
