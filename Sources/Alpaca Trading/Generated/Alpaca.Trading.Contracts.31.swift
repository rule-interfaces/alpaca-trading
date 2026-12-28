public import Alpaca_Trading_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlpacaTradingContracts.API.V2.Wallets.Whitelists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TravelRuleInfo: TravelRuleInfo.Interface, Sendable {
        public protocol Interface {
            func update(whitelistedAddressId: String, _ request: AlpacaTradingContracts.API.V2.Wallets.Whitelists.TravelRuleInfo.Request.Update) async throws(Alpaca.Trading.Failure)
        }
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.Whitelists.TravelRuleInfo: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Wallets.Whitelists.TravelRuleInfo.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/wallets/whitelists"
        \.whitelistedAddressId
        "travel-rule-info"
        HTTP.Body.json(AlpacaTradingContracts.API.V2.Wallets.Whitelists.TravelRuleInfo.Request.Update.self)
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.Whitelists.TravelRuleInfo {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.Wallets.Whitelists.TravelRuleInfo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var travelRuleInfo: Alpaca.Trading.TravelRuleInfo

        public init(travelRuleInfo: Alpaca.Trading.TravelRuleInfo) {
            self.travelRuleInfo = travelRuleInfo
        }
    }
}
