public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TravelRuleManualEntry: Hashable, Sendable, JSON.Coded {
        public var vaspName: String
        public var vaspWebsite: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(vaspName: String, vaspWebsite: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.vaspName = vaspName
            self.vaspWebsite = vaspWebsite
        }
    }
}
