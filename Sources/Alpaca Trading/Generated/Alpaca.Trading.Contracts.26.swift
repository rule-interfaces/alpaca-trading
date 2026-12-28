public import Alpaca_Trading_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AlpacaTradingContracts.API.V2.Wallets.Fees {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Estimate: Estimate.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AlpacaTradingContracts.API.V2.Wallets.Fees.Estimate.Request.GetQuery) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.WalletFeeEstimateResponse
        }
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.Fees.Estimate: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Wallets.Fees.Estimate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/wallets/fees/estimate"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.Wallets.Fees.Estimate.Request.GetQuery.self)
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.Fees.Estimate {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.Wallets.Fees.Estimate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var asset: String?
        public var fromAddress: String?
        public var toAddress: String?
        public var amount: String?

        public init(asset: String? = nil, fromAddress: String? = nil, toAddress: String? = nil, amount: String? = nil) {
            self.asset = asset
            self.fromAddress = fromAddress
            self.toAddress = toAddress
            self.amount = amount
        }
    }
}
