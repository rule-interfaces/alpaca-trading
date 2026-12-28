public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: Alpaca.Trading.Account.Status
        public var accountBlocked: Bool?
        public var accountNumber: String?
        public var accruedFees: String?
        public var balanceAsof: String?
        public var buyingPower: String?
        public var cash: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var cryptoStatus: Alpaca.Trading.Account.CryptoStatus?
        public var currency: String?
        public var equity: String?
        public var initialMargin: String?
        public var intradayAdjustments: String?
        public var lastEquity: String?
        public var lastMaintenanceMargin: String?
        public var longMarketValue: String?
        public var maintenanceMargin: String?
        public var multiplier: String?
        public var nonMarginableBuyingPower: String?
        public var optionsApprovedLevel: Int64?
        public var optionsBuyingPower: String?
        public var optionsTradingLevel: Int64?
        public var pendingRegTafFees: String?
        public var pendingTransferIn: String?
        public var pendingTransferOut: String?
        public var portfolioValue: String?
        public var regtBuyingPower: String?
        public var shortMarketValue: String?
        public var shortingEnabled: Bool?
        public var sma: String?
        public var tradeSuspendedByUser: Bool?
        public var tradingBlocked: Bool?
        public var transfersBlocked: Bool?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: Alpaca.Trading.Account.Status,
            accountBlocked: Bool? = nil,
            accountNumber: String? = nil,
            accruedFees: String? = nil,
            balanceAsof: String? = nil,
            buyingPower: String? = nil,
            cash: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            cryptoStatus: Alpaca.Trading.Account.CryptoStatus? = nil,
            currency: String? = nil,
            equity: String? = nil,
            initialMargin: String? = nil,
            intradayAdjustments: String? = nil,
            lastEquity: String? = nil,
            lastMaintenanceMargin: String? = nil,
            longMarketValue: String? = nil,
            maintenanceMargin: String? = nil,
            multiplier: String? = nil,
            nonMarginableBuyingPower: String? = nil,
            optionsApprovedLevel: Int64? = nil,
            optionsBuyingPower: String? = nil,
            optionsTradingLevel: Int64? = nil,
            pendingRegTafFees: String? = nil,
            pendingTransferIn: String? = nil,
            pendingTransferOut: String? = nil,
            portfolioValue: String? = nil,
            regtBuyingPower: String? = nil,
            shortMarketValue: String? = nil,
            shortingEnabled: Bool? = nil,
            sma: String? = nil,
            tradeSuspendedByUser: Bool? = nil,
            tradingBlocked: Bool? = nil,
            transfersBlocked: Bool? = nil
        ) {
            self.id = id
            self.status = status
            self.accountBlocked = accountBlocked
            self.accountNumber = accountNumber
            self.accruedFees = accruedFees
            self.balanceAsof = balanceAsof
            self.buyingPower = buyingPower
            self.cash = cash
            self.createdAt = createdAt
            self.cryptoStatus = cryptoStatus
            self.currency = currency
            self.equity = equity
            self.initialMargin = initialMargin
            self.intradayAdjustments = intradayAdjustments
            self.lastEquity = lastEquity
            self.lastMaintenanceMargin = lastMaintenanceMargin
            self.longMarketValue = longMarketValue
            self.maintenanceMargin = maintenanceMargin
            self.multiplier = multiplier
            self.nonMarginableBuyingPower = nonMarginableBuyingPower
            self.optionsApprovedLevel = optionsApprovedLevel
            self.optionsBuyingPower = optionsBuyingPower
            self.optionsTradingLevel = optionsTradingLevel
            self.pendingRegTafFees = pendingRegTafFees
            self.pendingTransferIn = pendingTransferIn
            self.pendingTransferOut = pendingTransferOut
            self.portfolioValue = portfolioValue
            self.regtBuyingPower = regtBuyingPower
            self.shortMarketValue = shortMarketValue
            self.shortingEnabled = shortingEnabled
            self.sma = sma
            self.tradeSuspendedByUser = tradeSuspendedByUser
            self.tradingBlocked = tradingBlocked
            self.transfersBlocked = transfersBlocked
        }
    }
}

extension Alpaca.Trading.Account.CryptoStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INACTIVE": .inactive
            case "PAPER_ONLY": .paperOnly
            case "ONBOARDING": .onboarding
            case "SUBMISSION_FAILED": .submissionFailed
            case "SUBMITTED": .submitted
            case "ACCOUNT_UPDATED": .accountUpdated
            case "APPROVAL_PENDING": .approvalPending
            case "ACTIVE": .active
            case "REJECTED": .rejected
            case "ACCOUNT_CLOSED": .accountClosed
            case "APPROVED": .approved
            case "ACCOUNT_CLOSED_PENDING": .accountClosedPending
            case "ACTION_REQUIRED": .actionRequired
            case "LIMITED": .limited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inactive: "INACTIVE"
        case .paperOnly: "PAPER_ONLY"
        case .onboarding: "ONBOARDING"
        case .submissionFailed: "SUBMISSION_FAILED"
        case .submitted: "SUBMITTED"
        case .accountUpdated: "ACCOUNT_UPDATED"
        case .approvalPending: "APPROVAL_PENDING"
        case .active: "ACTIVE"
        case .rejected: "REJECTED"
        case .accountClosed: "ACCOUNT_CLOSED"
        case .approved: "APPROVED"
        case .accountClosedPending: "ACCOUNT_CLOSED_PENDING"
        case .actionRequired: "ACTION_REQUIRED"
        case .limited: "LIMITED"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Account.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INACTIVE": .inactive
            case "PAPER_ONLY": .paperOnly
            case "ONBOARDING": .onboarding
            case "SUBMISSION_FAILED": .submissionFailed
            case "SUBMITTED": .submitted
            case "ACCOUNT_UPDATED": .accountUpdated
            case "APPROVAL_PENDING": .approvalPending
            case "ACTIVE": .active
            case "REJECTED": .rejected
            case "ACCOUNT_CLOSED": .accountClosed
            case "APPROVED": .approved
            case "ACCOUNT_CLOSED_PENDING": .accountClosedPending
            case "ACTION_REQUIRED": .actionRequired
            case "LIMITED": .limited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inactive: "INACTIVE"
        case .paperOnly: "PAPER_ONLY"
        case .onboarding: "ONBOARDING"
        case .submissionFailed: "SUBMISSION_FAILED"
        case .submitted: "SUBMITTED"
        case .accountUpdated: "ACCOUNT_UPDATED"
        case .approvalPending: "APPROVAL_PENDING"
        case .active: "ACTIVE"
        case .rejected: "REJECTED"
        case .accountClosed: "ACCOUNT_CLOSED"
        case .approved: "APPROVED"
        case .accountClosedPending: "ACCOUNT_CLOSED_PENDING"
        case .actionRequired: "ACTION_REQUIRED"
        case .limited: "LIMITED"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.Account {
    public enum CryptoStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inactive
        case paperOnly
        case onboarding
        case submissionFailed
        case submitted
        case accountUpdated
        case approvalPending
        case active
        case rejected
        case accountClosed
        case approved
        case accountClosedPending
        case actionRequired
        case limited
        case other(String)
    }
}

extension Alpaca.Trading.Account {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inactive
        case paperOnly
        case onboarding
        case submissionFailed
        case submitted
        case accountUpdated
        case approvalPending
        case active
        case rejected
        case accountClosed
        case approved
        case accountClosedPending
        case actionRequired
        case limited
        case other(String)
    }
}
