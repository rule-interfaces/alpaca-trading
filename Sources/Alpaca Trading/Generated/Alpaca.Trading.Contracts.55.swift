public import Alpaca_Trading_Types
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Alpaca.Trading.Path.V2.Account {
    public struct ActivityType: Sendable {
        package let contract: AlpacaTradingContracts.API
        package let activityType: String
    }
}

extension Alpaca.Trading.Path.V2.Account {
    public func activityType(_ activityType: String) -> Alpaca.Trading.Path.V2.Account.ActivityType { .init(contract: contract, activityType: activityType) }
}

extension Alpaca.Trading.Path.V2.Account.ActivityType {
    public func list(
        orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        direction: AlpacaTradingContracts.API.V2.Account.Activities.Request.ListActivityTypeQuery.Direction? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Alpaca.Trading.Failure) -> [AlpacaTradingContracts.API.V2.Account.Activities.Reply.ListActivityType] {
        try await self.contract.v2.account.activities.list(
            activityType: self.activityType,
            AlpacaTradingContracts.API.V2.Account.Activities.Request.ListActivityTypeQuery(
                orderId: orderId,
                date: date,
                until: until,
                after: after,
                direction: direction,
                pageSize: pageSize,
                pageToken: pageToken
            )
        )
    }
}
