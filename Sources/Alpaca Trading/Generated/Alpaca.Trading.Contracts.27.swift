public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlpacaTradingContracts.API.V2.Wallets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fees: Fees.Interface, Sendable {
        public protocol Interface {
            var estimate: AlpacaTradingContracts.API.V2.Wallets.Fees.Estimate { get }
        }
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.Fees: HTTP.Interface {}
