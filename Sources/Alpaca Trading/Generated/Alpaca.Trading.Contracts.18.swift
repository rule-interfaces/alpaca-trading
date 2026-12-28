public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlpacaTradingContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Options: Options.Interface, Sendable {
        public protocol Interface {
            var contracts: AlpacaTradingContracts.API.V2.Options.Contracts { get }
        }
    }
}

extension AlpacaTradingContracts.API.V2.Options: HTTP.Interface {}
