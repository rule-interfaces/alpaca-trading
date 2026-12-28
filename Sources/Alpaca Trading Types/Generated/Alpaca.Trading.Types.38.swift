public import Coder
public import Decimal
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityNonTradeDetail: Hashable, Sendable, JSON.Coded {
        public var systemDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var groupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var caId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var positionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var reorgId: String?
        public var cashPayout: String?
        public var cusip: String?
        public var dueBillOffDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var dueBillOnDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var entitledQty: String?
        public var exDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var foreign: Alpaca.Trading.ActivityNonTradeDetail.Foreign?
        public var isin: String?
        public var payableDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var rate: String?
        public var recordDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var special: Alpaca.Trading.ActivityNonTradeDetail.Special?
        public var symbol: String?
        public var newQty: String?
        public var paidQty: String?
        public var longTermRate: String?
        public var shortTermRate: String?
        public var newCusip: String?
        public var newIsin: String?
        public var newRate: String?
        public var oldCusip: String?
        public var oldIsin: String?
        public var oldRate: String?
        public var oldQty: String?
        public var dueBillRedemptionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var newSymbol: String?
        public var alternateCusip: String?
        public var alternateIsin: String?
        public var alternateQty: String?
        public var alternateRate: String?
        public var alternateSymbol: String?
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var oldSymbol: String?
        public var newPrice: String?
        public var sourceCusip: String?
        public var sourceIsin: String?
        public var sourcePrice: String?
        public var sourceRate: String?
        public var sourceSymbol: String?
        public var sourceQty: String?
        public var acquireeCusip: String?
        public var acquireeIsin: String?
        public var acquireeRate: String?
        public var acquireeSymbol: String?
        public var acquirerCusip: String?
        public var acquirerIsin: String?
        public var acquirerRate: String?
        public var acquirerSymbol: String?
        public var acquireeQty: String?
        public var acquirerQty: String?
        public var cashRate: String?
        public var positionQty: String?
        public var paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var qty: String?
        public var accruedInterestRate: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var interestType: Alpaca.Trading.ActivityNonTradeDetail.InterestType?
        public var orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var parentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var price: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var removedQty: String?
        public var expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var newContractSymbol: String?
        public var oldContractSymbol: String?
        public var contractSymbol: String?
        public var externalId: String?
        public var holdDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contra: String?
        public var taxCountry: String?
        public var taxRate: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var journalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var issuer: String?
        public var bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var executionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var swapRate: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var transferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        @inline(never)
        public init(
            systemDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            groupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            caId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            positionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            reorgId: String? = nil,
            cashPayout: String? = nil,
            cusip: String? = nil,
            dueBillOffDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dueBillOnDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            entitledQty: String? = nil,
            exDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            foreign: Alpaca.Trading.ActivityNonTradeDetail.Foreign? = nil,
            isin: String? = nil,
            payableDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            rate: String? = nil,
            recordDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            special: Alpaca.Trading.ActivityNonTradeDetail.Special? = nil,
            symbol: String? = nil,
            newQty: String? = nil,
            paidQty: String? = nil,
            longTermRate: String? = nil,
            shortTermRate: String? = nil,
            newCusip: String? = nil,
            newIsin: String? = nil,
            newRate: String? = nil,
            oldCusip: String? = nil,
            oldIsin: String? = nil,
            oldRate: String? = nil,
            oldQty: String? = nil,
            dueBillRedemptionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            newSymbol: String? = nil,
            alternateCusip: String? = nil,
            alternateIsin: String? = nil,
            alternateQty: String? = nil,
            alternateRate: String? = nil,
            alternateSymbol: String? = nil,
            effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            oldSymbol: String? = nil,
            newPrice: String? = nil,
            sourceCusip: String? = nil,
            sourceIsin: String? = nil,
            sourcePrice: String? = nil,
            sourceRate: String? = nil,
            sourceSymbol: String? = nil,
            sourceQty: String? = nil,
            acquireeCusip: String? = nil,
            acquireeIsin: String? = nil,
            acquireeRate: String? = nil,
            acquireeSymbol: String? = nil,
            acquirerCusip: String? = nil,
            acquirerIsin: String? = nil,
            acquirerRate: String? = nil,
            acquirerSymbol: String? = nil,
            acquireeQty: String? = nil,
            acquirerQty: String? = nil,
            cashRate: String? = nil,
            positionQty: String? = nil,
            paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            qty: String? = nil,
            accruedInterestRate: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            interestType: Alpaca.Trading.ActivityNonTradeDetail.InterestType? = nil,
            orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            parentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            price: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            removedQty: String? = nil,
            expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            newContractSymbol: String? = nil,
            oldContractSymbol: String? = nil,
            contractSymbol: String? = nil,
            externalId: String? = nil,
            holdDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contra: String? = nil,
            taxCountry: String? = nil,
            taxRate: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            journalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            issuer: String? = nil,
            bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            executionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            swapRate: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            transferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.systemDate = systemDate
            self.groupId = groupId
            self.caId = caId
            self.positionDate = positionDate
            self.reorgId = reorgId
            self.cashPayout = cashPayout
            self.cusip = cusip
            self.dueBillOffDate = dueBillOffDate
            self.dueBillOnDate = dueBillOnDate
            self.entitledQty = entitledQty
            self.exDate = exDate
            self.foreign = foreign
            self.isin = isin
            self.payableDate = payableDate
            self.rate = rate
            self.recordDate = recordDate
            self.special = special
            self.symbol = symbol
            self.newQty = newQty
            self.paidQty = paidQty
            self.longTermRate = longTermRate
            self.shortTermRate = shortTermRate
            self.newCusip = newCusip
            self.newIsin = newIsin
            self.newRate = newRate
            self.oldCusip = oldCusip
            self.oldIsin = oldIsin
            self.oldRate = oldRate
            self.oldQty = oldQty
            self.dueBillRedemptionDate = dueBillRedemptionDate
            self.newSymbol = newSymbol
            self.alternateCusip = alternateCusip
            self.alternateIsin = alternateIsin
            self.alternateQty = alternateQty
            self.alternateRate = alternateRate
            self.alternateSymbol = alternateSymbol
            self.effectiveDate = effectiveDate
            self.oldSymbol = oldSymbol
            self.newPrice = newPrice
            self.sourceCusip = sourceCusip
            self.sourceIsin = sourceIsin
            self.sourcePrice = sourcePrice
            self.sourceRate = sourceRate
            self.sourceSymbol = sourceSymbol
            self.sourceQty = sourceQty
            self.acquireeCusip = acquireeCusip
            self.acquireeIsin = acquireeIsin
            self.acquireeRate = acquireeRate
            self.acquireeSymbol = acquireeSymbol
            self.acquirerCusip = acquirerCusip
            self.acquirerIsin = acquirerIsin
            self.acquirerRate = acquirerRate
            self.acquirerSymbol = acquirerSymbol
            self.acquireeQty = acquireeQty
            self.acquirerQty = acquirerQty
            self.cashRate = cashRate
            self.positionQty = positionQty
            self.paymentDate = paymentDate
            self.qty = qty
            self.accruedInterestRate = accruedInterestRate
            self.interestType = interestType
            self.orderId = orderId
            self.parentId = parentId
            self.price = price
            self.removedQty = removedQty
            self.expirationDate = expirationDate
            self.newContractSymbol = newContractSymbol
            self.oldContractSymbol = oldContractSymbol
            self.contractSymbol = contractSymbol
            self.externalId = externalId
            self.holdDate = holdDate
            self.requestId = requestId
            self.contra = contra
            self.taxCountry = taxCountry
            self.taxRate = taxRate
            self.journalId = journalId
            self.issuer = issuer
            self.bankTransactionId = bankTransactionId
            self.executionId = executionId
            self.swapRate = swapRate
            self.transferId = transferId
        }
    }
}

extension Alpaca.Trading.ActivityNonTradeDetail.Foreign {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.ActivityNonTradeDetail.Special {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.ActivityNonTradeDetail.InterestType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "coupon": .coupon
            case "accrued": .accrued
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .coupon: "coupon"
        case .accrued: "accrued"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.ActivityNonTradeDetail {
    public enum Foreign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}

extension Alpaca.Trading.ActivityNonTradeDetail {
    public enum Special: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}

extension Alpaca.Trading.ActivityNonTradeDetail {
    public enum InterestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case coupon
        case accrued
        case other(String)
    }
}
