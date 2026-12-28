public import Alpaca_Trading_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AlpacaTradingContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Account: Account.Interface, Sendable {
        public protocol Interface {
            var activities: AlpacaTradingContracts.API.V2.Account.Activities { get }
            var configurations: AlpacaTradingContracts.API.V2.Account.Configurations { get }
            var portfolio: AlpacaTradingContracts.API.V2.Account.Portfolio { get }
            func get() async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Account
        }
    }
}

extension AlpacaTradingContracts.API.V2.Account: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Account.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/account"
    }
}
