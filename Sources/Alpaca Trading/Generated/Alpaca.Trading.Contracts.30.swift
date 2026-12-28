public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlpacaTradingContracts.API.V2.Wallets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TravelRule: TravelRule.Interface, Sendable {
        public protocol Interface {
            var vasps: AlpacaTradingContracts.API.V2.Wallets.TravelRule.Vasps { get }
        }
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.TravelRule: HTTP.Interface {}
