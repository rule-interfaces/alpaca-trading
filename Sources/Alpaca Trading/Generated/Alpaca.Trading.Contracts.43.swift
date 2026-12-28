public import Alpaca_Trading_Types
public import Coder
public import IETF_RFC_3339

extension Alpaca.Trading.Path.V1 {
    public struct Locates: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V1 {
    public var locates: Alpaca.Trading.Path.V1.Locates { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V1.Locates {
    public func list(
        pageToken: String? = nil,
        limit: Int64? = nil,
        status: AlpacaTradingContracts.API.V1.Locates.Request.ListQuery.Status? = nil,
        symbol: String? = nil,
        start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.ListLocatesResponse {
        try await self.contract.v1.locates.list(AlpacaTradingContracts.API.V1.Locates.Request.ListQuery(pageToken: pageToken, limit: limit, status: status, symbol: symbol, start: start, end: end))
    }

    public func create(
        _ headers: AlpacaTradingContracts.API.V1.Locates.Request.CreateHeaders,
        _ request: AlpacaTradingContracts.API.V1.Locates.Request.Create
    ) async throws(Alpaca.Trading.Failure) -> Alpaca.Trading.Locate {
        try await self.contract.v1.locates.create(headers, request)
    }
}
