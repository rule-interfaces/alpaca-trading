public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2.Tokenization {
    public struct RequestsByClientRequestId: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2.Tokenization {
    public var requestsByClientRequestId: Alpaca.Trading.Path.V2.Tokenization.RequestsByClientRequestId { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Tokenization.RequestsByClientRequestId {
    public func get(clientRequestId: String) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.TokenizationRequest {
        try await self.contract.v2.tokenization.requestsByClientRequestId.get(AlpacaTradingContracts.API.V2.Tokenization.RequestsByClientRequestId.Request.GetQuery(clientRequestId: clientRequestId))
    }
}
