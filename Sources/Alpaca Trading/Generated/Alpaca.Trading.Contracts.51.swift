public import Alpaca_Trading_Types
public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Alpaca.Trading.Path.V2.Account {
    public struct Activities: Sendable {
        package let contract: AlpacaTradingContracts.API
    }
}

extension Alpaca.Trading.Path.V2.Account {
    public var activities: Alpaca.Trading.Path.V2.Account.Activities { .init(contract: contract) }
}

extension Alpaca.Trading.Path.V2.Account.Activities {
    public func list(
        activityTypes: Alpaca.Trading.Joined<AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery.ActivityTypes>? = nil,
        category: AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery.Category? = nil,
        orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        direction: AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery.Direction? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Alpaca.Trading.Failure) -> [AlpacaTradingContracts.API.V2.Account.Activities.Reply.ListQuery] {
        try await self.contract.v2.account.activities.list(
            AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery(
                activityTypes: activityTypes,
                category: category,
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
