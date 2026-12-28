public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2.Tokenization {
    public struct Mint: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2.Tokenization {
    public var mint: Alpaca.Trading.Path.V2.Tokenization.Mint { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Tokenization.Mint {
    public func create(
        _ headers: AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.CreateHeaders,
        _ request: AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.Create
    ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.TokenizationMintResponse {
        try await self.contract.v2.tokenization.mint.create(headers, request)
    }
}
