public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlpacaTradingContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CorporateActions: CorporateActions.Interface, Sendable {
        public protocol Interface {
            var announcements: AlpacaTradingContracts.API.V2.CorporateActions.Announcements { get }
        }
    }
}

extension AlpacaTradingContracts.API.V2.CorporateActions: HTTP.Interface {}
