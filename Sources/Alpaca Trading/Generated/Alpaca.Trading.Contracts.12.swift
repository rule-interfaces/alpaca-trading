public import Alpaca_Trading_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AlpacaTradingContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assets: Assets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AlpacaTradingContracts.API.V2.Assets.Request.ListQuery) async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.Asset]
            func get(symbolOrAssetId: String) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Asset
        }
    }
}

extension AlpacaTradingContracts.API.V2.Assets: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Assets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/assets"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.Assets.Request.ListQuery.self)
    }
}

extension AlpacaTradingContracts.API.V2.Assets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/assets"
        \.symbolOrAssetId
    }
}

extension AlpacaTradingContracts.API.V2.Assets {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.Assets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: String?
        public var assetClass: String?
        public var exchange: String?
        public var attributes: Alpaca.Trading.Joined<AlpacaTradingContracts.API.V2.Assets.Request.ListQuery.Attributes>?

        public init(
            status: String? = nil,
            assetClass: String? = nil,
            exchange: String? = nil,
            attributes: Alpaca.Trading.Joined<AlpacaTradingContracts.API.V2.Assets.Request.ListQuery.Attributes>? = nil
        ) {
            self.status = status
            self.assetClass = assetClass
            self.exchange = exchange
            self.attributes = attributes
        }
    }
}

extension AlpacaTradingContracts.API.V2.Assets.Request.ListQuery.Attributes {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.Assets.Request.ListQuery {
    public enum Attributes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ptpNoException = "ptp_no_exception"
        case ptpWithException = "ptp_with_exception"
        case ipo
        case hasOptions = "has_options"
        case optionsLateClose = "options_late_close"
        case fractionalEhEnabled = "fractional_eh_enabled"
        case overnightTradable = "overnight_tradable"
        case overnightHalted = "overnight_halted"
    }
}
