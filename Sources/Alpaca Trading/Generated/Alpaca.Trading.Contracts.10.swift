public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlpacaTradingContracts.API.V2.Account {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Portfolio: Portfolio.Interface, Sendable {
        public protocol Interface {
            var history: AlpacaTradingContracts.API.V2.Account.Portfolio.History { get }
        }
    }
}

extension AlpacaTradingContracts.API.V2.Account.Portfolio: HTTP.Interface {}
