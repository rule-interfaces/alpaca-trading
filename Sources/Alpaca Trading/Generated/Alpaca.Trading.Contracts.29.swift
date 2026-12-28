public import Alpaca_Trading_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AlpacaTradingContracts.API.V2.Wallets.TravelRule {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vasps: Vasps.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AlpacaTradingContracts.API.V2.Wallets.TravelRule.Vasps.Request.ListQuery) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.SearchVASPsResponse
        }
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.TravelRule.Vasps: HTTP.Interface {}

extension AlpacaTradingContracts.API.V2.Wallets.TravelRule.Vasps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/wallets/travel-rule/vasps"
        HTTP.Query.form(AlpacaTradingContracts.API.V2.Wallets.TravelRule.Vasps.Request.ListQuery.self)
    }
}

extension AlpacaTradingContracts.API.V2.Wallets.TravelRule.Vasps {
    public enum Request {}
}

extension AlpacaTradingContracts.API.V2.Wallets.TravelRule.Vasps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var q: String?
        @Named("emailDomain")
        public var emailDomain: String?
        @Named("chainalysisName")
        public var chainalysisName: String?
        public var fields: String?
        public var page: Int64?
        public var perPage: Int64?
        public var order: String?
        @Named("includeSubsidiaryVASPs")
        public var includeSubsidiaryVasps: Bool?

        public init(
            q: String? = nil,
            emailDomain: String? = nil,
            chainalysisName: String? = nil,
            fields: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: String? = nil,
            includeSubsidiaryVasps: Bool? = nil
        ) {
            self.q = q
            self.emailDomain = emailDomain
            self.chainalysisName = chainalysisName
            self.fields = fields
            self.page = page
            self.perPage = perPage
            self.order = order
            self.includeSubsidiaryVasps = includeSubsidiaryVasps
        }
    }
}
