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
        issuer: AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.Create.Issuer,
        network: AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.Create.Network,
        qty: String,
        underlyingSymbol: String,
        walletAddress: String,
        clientRequestId: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.TokenizationMintResponse {
        try await self.contract.v2.tokenization.mint.create(
            AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.Create(
                issuer: issuer,
                network: network,
                qty: qty,
                underlyingSymbol: underlyingSymbol,
                walletAddress: walletAddress,
                clientRequestId: clientRequestId
            )
        )
    }
}
