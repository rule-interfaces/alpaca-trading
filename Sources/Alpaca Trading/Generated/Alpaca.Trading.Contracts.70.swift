public import Alpaca_Trading_Types
public import Coder
public import IETF_RFC_3339

extension Alpaca.Trading.Path.V2.Tokenization {
    public struct Requests: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2.Tokenization {
    public var requests: Alpaca.Trading.Path.V2.Tokenization.Requests { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Tokenization.Requests {
    public func list(
        type: AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.TypeValue? = nil,
        status: AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.Status? = nil,
        underlyingSymbol: String? = nil,
        issuer: AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.Issuer? = nil,
        network: AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.Network? = nil,
        after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.TokenizationRequest] {
        try await self.contract.v2.tokenization.requests.list(
            AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery(
                type: type,
                status: status,
                underlyingSymbol: underlyingSymbol,
                issuer: issuer,
                network: network,
                after: after,
                before: before
            )
        )
    }
}
