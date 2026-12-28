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

extension AlpacaTradingContracts.API.V2.CorporateActions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Announcements: Announcements.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request.ListQuery) async throws(Alpaca.Trading.Failure) -> [Alpaca.Trading.CorporateAnnouncement]
            func get(id: String) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.CorporateAnnouncement
        }
    }
}

extension AlpacaTradingContracts.API.V2.CorporateActions.Announcements: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.CorporateActions.Announcements.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/corporate_actions/announcements"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request.ListQuery.self)
    }
}

extension AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/corporate_actions/announcements"
        \.id
    }
}

extension AlpacaTradingContracts.API.V2.CorporateActions.Announcements {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var caTypes: Alpaca.Trading.Joined<AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request.ListQuery.CaTypes>
        public var since: String
        public var until: String
        public var symbol: String?
        public var cusip: String?
        public var dateType: AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request.ListQuery.DateType?

        public init(
            caTypes: Alpaca.Trading.Joined<AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request.ListQuery.CaTypes>,
            since: String,
            until: String,
            symbol: String? = nil,
            cusip: String? = nil,
            dateType: AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request.ListQuery.DateType? = nil
        ) {
            self.caTypes = caTypes
            self.since = since
            self.until = until
            self.symbol = symbol
            self.cusip = cusip
            self.dateType = dateType
        }
    }
}

extension AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request.ListQuery.CaTypes {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request.ListQuery.DateType {
    public var description: String { rawValue }
}

extension AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request.ListQuery {
    public enum CaTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case spinoff = "Spinoff"
        case merger = "Merger"
        case split = "Split"
        case reorg = "Reorg"
        case dividend = "Dividend"
    }
}

extension AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request.ListQuery {
    public enum DateType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case declarationDate = "declaration_date"
        case exDate = "ex_date"
        case recordDate = "record_date"
        case payableDate = "payable_date"
    }
}
