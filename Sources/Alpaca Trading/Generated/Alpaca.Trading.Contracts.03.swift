public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlpacaTradingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var locates: AlpacaTradingContracts.API.V1.Locates { get }
        }
    }
}

extension AlpacaTradingContracts.API.V1: HTTP.Interface {}
