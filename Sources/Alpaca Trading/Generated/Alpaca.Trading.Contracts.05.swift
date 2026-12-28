public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlpacaTradingContracts.API.V2beta1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var activities: AlpacaTradingContracts.API.V2beta1.Events.Activities { get }
        }
    }
}

extension AlpacaTradingContracts.API.V2beta1.Events: HTTP.Interface {}
