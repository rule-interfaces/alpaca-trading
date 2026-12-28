public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlpacaTradingContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokenization: Tokenization.Interface, Sendable {
        public protocol Interface {
            var mint: AlpacaTradingContracts.API.V2.Tokenization.Mint { get }
            var requests: AlpacaTradingContracts.API.V2.Tokenization.Requests { get }
            var requestsByClientRequestId: AlpacaTradingContracts.API.V2.Tokenization.RequestsByClientRequestId { get }
        }
    }
}

extension AlpacaTradingContracts.API.V2.Tokenization: HTTP.Interface {}
