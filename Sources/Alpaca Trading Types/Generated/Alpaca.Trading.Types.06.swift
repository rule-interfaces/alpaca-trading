public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NonTradeActivity: Hashable, Sendable, JSON.Coded {
        public var activityType: Alpaca.Trading.NonTradeActivity.ActivityType
        public var id: String
        public var activitySubType: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var currency: String?
        public var cusip: String?
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var groupId: String?
        public var netAmount: String?
        public var perShareAmount: String?
        public var qty: String?
        public var status: Alpaca.Trading.NonTradeActivity.Status?
        public var symbol: String?

        public init(
            activityType: Alpaca.Trading.NonTradeActivity.ActivityType,
            id: String,
            activitySubType: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currency: String? = nil,
            cusip: String? = nil,
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            groupId: String? = nil,
            netAmount: String? = nil,
            perShareAmount: String? = nil,
            qty: String? = nil,
            status: Alpaca.Trading.NonTradeActivity.Status? = nil,
            symbol: String? = nil
        ) {
            self.activityType = activityType
            self.id = id
            self.activitySubType = activitySubType
            self.createdAt = createdAt
            self.currency = currency
            self.cusip = cusip
            self.date = date
            self.groupId = groupId
            self.netAmount = netAmount
            self.perShareAmount = perShareAmount
            self.qty = qty
            self.status = status
            self.symbol = symbol
        }
    }
}

extension Alpaca.Trading.NonTradeActivity.ActivityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FILL": .fill
            case "ACATC": .acatc
            case "ACATS": .acats
            case "ALLOC": .alloc
            case "CFEE": .cfee
            case "CGD": .cgd
            case "CIL": .cil
            case "CORR": .corr
            case "CSD": .csd
            case "CSR": .csr
            case "CSW": .csw
            case "DIV": .div
            case "DIVCGL": .divcgl
            case "DIVCGS": .divcgs
            case "DIVFEE": .divfee
            case "DIVFT": .divft
            case "DIVNRA": .divnra
            case "DIVROC": .divroc
            case "DIVTW": .divtw
            case "DIVTXEX": .divtxex
            case "DIVWH": .divwh
            case "DTCS": .dtcs
            case "DVF": .dvf
            case "ECEXP": .ecexp
            case "EXTRD": .extrd
            case "FEE": .fee
            case "FIMAT": .fimat
            case "FXCNV": .fxcnv
            case "FXTRD": .fxtrd
            case "INT": .int
            case "INTNRA": .intnra
            case "INTTW": .inttw
            case "INVPNL": .invpnl
            case "JNL": .jnl
            case "JNLC": .jnlc
            case "JNLS": .jnls
            case "MA": .ma
            case "MEM": .mem
            case "NC": .nc
            case "OPASN": .opasn
            case "OPCA": .opca
            case "OPCSH": .opcsh
            case "OPEXC": .opexc
            case "OPEXP": .opexp
            case "OPTRD": .optrd
            case "PTC": .ptc
            case "PTR": .ptr
            case "REO": .reo
            case "REORG": .reorg
            case "SC": .sc
            case "SEG": .seg
            case "SPIN": .spin
            case "SPLIT": .split
            case "SSO": .sso
            case "SSP": .ssp
            case "SUB": .sub
            case "VOF": .vof
            case "WH": .wh
            case "FOPT": .fopt
            case "OCT": .oct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fill: "FILL"
        case .acatc: "ACATC"
        case .acats: "ACATS"
        case .alloc: "ALLOC"
        case .cfee: "CFEE"
        case .cgd: "CGD"
        case .cil: "CIL"
        case .corr: "CORR"
        case .csd: "CSD"
        case .csr: "CSR"
        case .csw: "CSW"
        case .div: "DIV"
        case .divcgl: "DIVCGL"
        case .divcgs: "DIVCGS"
        case .divfee: "DIVFEE"
        case .divft: "DIVFT"
        case .divnra: "DIVNRA"
        case .divroc: "DIVROC"
        case .divtw: "DIVTW"
        case .divtxex: "DIVTXEX"
        case .divwh: "DIVWH"
        case .dtcs: "DTCS"
        case .dvf: "DVF"
        case .ecexp: "ECEXP"
        case .extrd: "EXTRD"
        case .fee: "FEE"
        case .fimat: "FIMAT"
        case .fxcnv: "FXCNV"
        case .fxtrd: "FXTRD"
        case .int: "INT"
        case .intnra: "INTNRA"
        case .inttw: "INTTW"
        case .invpnl: "INVPNL"
        case .jnl: "JNL"
        case .jnlc: "JNLC"
        case .jnls: "JNLS"
        case .ma: "MA"
        case .mem: "MEM"
        case .nc: "NC"
        case .opasn: "OPASN"
        case .opca: "OPCA"
        case .opcsh: "OPCSH"
        case .opexc: "OPEXC"
        case .opexp: "OPEXP"
        case .optrd: "OPTRD"
        case .ptc: "PTC"
        case .ptr: "PTR"
        case .reo: "REO"
        case .reorg: "REORG"
        case .sc: "SC"
        case .seg: "SEG"
        case .spin: "SPIN"
        case .split: "SPLIT"
        case .sso: "SSO"
        case .ssp: "SSP"
        case .sub: "SUB"
        case .vof: "VOF"
        case .wh: "WH"
        case .fopt: "FOPT"
        case .oct: "OCT"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.NonTradeActivity.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "executed": .executed
            case "correct": .correct
            case "canceled": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .executed: "executed"
        case .correct: "correct"
        case .canceled: "canceled"
        case .other(let value): value
        }
    }
}

extension Alpaca.Trading.NonTradeActivity {
    public enum ActivityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fill
        case acatc
        case acats
        case alloc
        case cfee
        case cgd
        case cil
        case corr
        case csd
        case csr
        case csw
        case div
        case divcgl
        case divcgs
        case divfee
        case divft
        case divnra
        case divroc
        case divtw
        case divtxex
        case divwh
        case dtcs
        case dvf
        case ecexp
        case extrd
        case fee
        case fimat
        case fxcnv
        case fxtrd
        case int
        case intnra
        case inttw
        case invpnl
        case jnl
        case jnlc
        case jnls
        case ma
        case mem
        case nc
        case opasn
        case opca
        case opcsh
        case opexc
        case opexp
        case optrd
        case ptc
        case ptr
        case reo
        case reorg
        case sc
        case seg
        case spin
        case split
        case sso
        case ssp
        case sub
        case vof
        case wh
        case fopt
        case oct
        case other(String)
    }
}

extension Alpaca.Trading.NonTradeActivity {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case executed
        case correct
        case canceled
        case other(String)
    }
}
