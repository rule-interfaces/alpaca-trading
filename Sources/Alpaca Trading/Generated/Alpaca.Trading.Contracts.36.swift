public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlpacaTradingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var account: AlpacaTradingContracts.API.V2.Account { get }
            var assets: AlpacaTradingContracts.API.V2.Assets { get }
            var calendar: AlpacaTradingContracts.API.V2.Calendar { get }
            var clock: AlpacaTradingContracts.API.V2.Clock { get }
            var corporateActions: AlpacaTradingContracts.API.V2.CorporateActions { get }
            var options: AlpacaTradingContracts.API.V2.Options { get }
            var orders: AlpacaTradingContracts.API.V2.Orders { get }
            var ordersByClientOrderId: AlpacaTradingContracts.API.V2.OrdersByClientOrderId { get }
            var positions: AlpacaTradingContracts.API.V2.Positions { get }
            var tokenization: AlpacaTradingContracts.API.V2.Tokenization { get }
            var wallets: AlpacaTradingContracts.API.V2.Wallets { get }
            var watchlists: AlpacaTradingContracts.API.V2.Watchlists { get }
            var watchlistsByName: AlpacaTradingContracts.API.V2.WatchlistsByName { get }
        }
    }
}

extension AlpacaTradingContracts.API.V2: HTTP.Interface {}
