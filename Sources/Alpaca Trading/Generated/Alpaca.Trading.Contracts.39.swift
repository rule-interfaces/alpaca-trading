public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlpacaTradingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var calendar: AlpacaTradingContracts.API.V3.Calendar { get }
            var clock: AlpacaTradingContracts.API.V3.Clock { get }
        }
    }
}

extension AlpacaTradingContracts.API.V3: HTTP.Interface {}
