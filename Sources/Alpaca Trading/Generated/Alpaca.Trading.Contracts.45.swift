public import Alpaca_Trading_Types
public import Coder
public import IETF_RFC_9562

extension Alpaca.Trading.Path.V1 {
    public struct Locate: Sendable {
        package let contract: AlpacaTradingContracts.API
        package let locateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Alpaca.Trading.Path.V1 {
    public func locate(_ locateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Alpaca.Trading.Path.V1.Locate { .init(contract: contract, locateId: locateId) }
}

extension Alpaca.Trading.Path.V1.Locate {
    public func get() async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Locate { try await self.contract.v1.locates.get(locateId: self.locateId) }
}
