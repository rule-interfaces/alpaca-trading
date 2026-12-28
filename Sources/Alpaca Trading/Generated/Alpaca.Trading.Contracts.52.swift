public import Alpaca_Trading_Types

extension Alpaca.Trading.Path.V2.Account {
    public struct Configurations: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2.Account {
    public var configurations: Alpaca.Trading.Path.V2.Account.Configurations { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Account.Configurations {
    public func get() async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.AccountConfigurations { try await self.contract.v2.account.configurations.get() }

    public func update(
        disableOvernightTrading: Bool? = nil,
        fractionalTrading: Bool? = nil,
        maxMarginMultiplier: String? = nil,
        maxOptionsTradingLevel: Int64? = nil,
        noShorting: Bool? = nil,
        ptpNoExceptionEntry: Bool? = nil,
        suspendTrade: Bool? = nil,
        tradeConfirmEmail: AlpacaTradingContracts.API.V2.Account.Configurations.Request.Update.TradeConfirmEmail? = nil
    ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.AccountConfigurations {
        try await self.contract.v2.account.configurations.update(
            AlpacaTradingContracts.API.V2.Account.Configurations.Request.Update(
                disableOvernightTrading: disableOvernightTrading,
                fractionalTrading: fractionalTrading,
                maxMarginMultiplier: maxMarginMultiplier,
                maxOptionsTradingLevel: maxOptionsTradingLevel,
                noShorting: noShorting,
                ptpNoExceptionEntry: ptpNoExceptionEntry,
                suspendTrade: suspendTrade,
                tradeConfirmEmail: tradeConfirmEmail
            )
        )
    }
}
