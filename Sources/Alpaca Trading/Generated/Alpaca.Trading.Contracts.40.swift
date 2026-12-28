public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlpacaTradingContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: AlpacaTradingContracts.API.V1 { get }
            var v2beta1: AlpacaTradingContracts.API.V2beta1 { get }
            var v2: AlpacaTradingContracts.API.V2 { get }
            var v3: AlpacaTradingContracts.API.V3 { get }
        }
    }
}

extension AlpacaTradingContracts.API: HTTP.Interface {}
