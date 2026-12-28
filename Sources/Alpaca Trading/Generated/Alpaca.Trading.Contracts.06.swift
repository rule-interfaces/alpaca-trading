public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlpacaTradingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2beta1: V2beta1.Interface, Sendable {
        public protocol Interface {
            var events: AlpacaTradingContracts.API.V2beta1.Events { get }
        }
    }
}

extension AlpacaTradingContracts.API.V2beta1: HTTP.Interface {}
