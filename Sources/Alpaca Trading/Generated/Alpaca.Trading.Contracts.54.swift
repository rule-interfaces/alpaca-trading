public import Alpaca_Trading_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Alpaca.Trading.Path.V2.Account.Portfolio {
    public struct History: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2.Account.Portfolio {
    public var history: Alpaca.Trading.Path.V2.Account.Portfolio.History { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Account.Portfolio.History {
    public func get(
        period: String? = nil,
        timeframe: AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.Timeframe? = nil,
        intradayReporting: AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.IntradayReporting? = nil,
        start: String? = nil,
        pnlReset: AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.PnlReset? = nil,
        end: String? = nil,
        extendedHours: String? = nil,
        cashflowTypes: String? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.PortfolioHistory {
        try await self.contract.v2.account.portfolio.history.get(
            AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery(
                period: period,
                timeframe: timeframe,
                intradayReporting: intradayReporting,
                start: start,
                pnlReset: pnlReset,
                end: end,
                extendedHours: extendedHours,
                cashflowTypes: cashflowTypes,
                dateStart: dateStart,
                dateEnd: dateEnd
            )
        ).body
    }

    public func getReply(
        period: String? = nil,
        timeframe: AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.Timeframe? = nil,
        intradayReporting: AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.IntradayReporting? = nil,
        start: String? = nil,
        pnlReset: AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.PnlReset? = nil,
        end: String? = nil,
        extendedHours: String? = nil,
        cashflowTypes: String? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Alpaca.Trading.Failure) -> HTTP.Reply.Message<AlpacaTradingContracts.API.V2.Account.Portfolio.History.Reply.GetHeaders, Alpaca.Trading.PortfolioHistory> {
        try await self.contract.v2.account.portfolio.history.get(
            AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery(
                period: period,
                timeframe: timeframe,
                intradayReporting: intradayReporting,
                start: start,
                pnlReset: pnlReset,
                end: end,
                extendedHours: extendedHours,
                cashflowTypes: cashflowTypes,
                dateStart: dateStart,
                dateEnd: dateEnd
            )
        )
    }
}
