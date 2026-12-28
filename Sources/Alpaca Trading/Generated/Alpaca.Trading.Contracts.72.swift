public import Alpaca_Trading_Types
public import Coder
public import IETF_RFC_9562

extension Alpaca.Trading.Path.V2.Tokenization {
    public struct Request: Sendable {
        package let contract: AlpacaTradingContracts.API
        package let tokenizationRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Alpaca.Trading.Path.V2.Tokenization {
    public func request(_ tokenizationRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Alpaca.Trading.Path.V2.Tokenization.Request {
        .init(contract: contract, tokenizationRequestId: tokenizationRequestId)
    }
}

extension Alpaca.Trading.Path.V2.Tokenization.Request {
    public func get() async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.TokenizationRequest {
        try await self.contract.v2.tokenization.requests.get(tokenizationRequestId: self.tokenizationRequestId)
    }
}
