public import Coder
public import Decimal
public import IETF_RFC_3339
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CorporateAnnouncement: Hashable, Sendable, JSON.Coded {
        public var caSubType: String?
        public var caType: Alpaca.Trading.CorporateAnnouncement.CaType?
        public var cash: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var corporateActionId: String?
        public var declarationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var exDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var id: String?
        public var initiatingOriginalCusip: String?
        public var initiatingSymbol: String?
        public var newRate: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var oldRate: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var payableDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var recordDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var targetOriginalCusip: String?
        public var targetSymbol: String?

        public init(
            caSubType: String? = nil,
            caType: Alpaca.Trading.CorporateAnnouncement.CaType? = nil,
            cash: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            corporateActionId: String? = nil,
            declarationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            exDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            id: String? = nil,
            initiatingOriginalCusip: String? = nil,
            initiatingSymbol: String? = nil,
            newRate: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            oldRate: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            payableDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            recordDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            targetOriginalCusip: String? = nil,
            targetSymbol: String? = nil
        ) {
            self.caSubType = caSubType
            self.caType = caType
            self.cash = cash
            self.corporateActionId = corporateActionId
            self.declarationDate = declarationDate
            self.effectiveDate = effectiveDate
            self.exDate = exDate
            self.id = id
            self.initiatingOriginalCusip = initiatingOriginalCusip
            self.initiatingSymbol = initiatingSymbol
            self.newRate = newRate
            self.oldRate = oldRate
            self.payableDate = payableDate
            self.recordDate = recordDate
            self.targetOriginalCusip = targetOriginalCusip
            self.targetSymbol = targetSymbol
        }
    }
}

extension Alpaca.Trading.CorporateAnnouncement.CaType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Spinoff": .spinoff
            case "Merger": .merger
            case "Split": .split
            case "Reorg": .reorg
            case "Dividend": .dividend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .spinoff: "Spinoff"
        case .merger: "Merger"
        case .split: "Split"
        case .reorg: "Reorg"
        case .dividend: "Dividend"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.CorporateAnnouncement {
    public enum CaType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case spinoff
        case merger
        case split
        case reorg
        case dividend
        case other(String)
    }
}
