public import Alpaca_Trading_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AlpacaTradingContracts.API.V2.Wallets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transfers: Transfers.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.CryptoTransfer]
            func get(transferId: String) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.CryptoTransfer
        }
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.Transfers: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Wallets.Transfers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/wallets/transfers"
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.Transfers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/wallets/transfers"
        \.transferId
    }
}
