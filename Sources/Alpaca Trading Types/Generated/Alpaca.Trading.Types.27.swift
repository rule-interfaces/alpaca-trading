public import JSON
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TravelRuleInfo: Hashable, Sendable, JSON.Coded {
        public var beneficiaryCountryOfResidence: String?
        public var beneficiaryEntityName: String?
        public var beneficiaryFamilyName: String?
        public var beneficiaryGeographicAddressBuildingNumber: String?
        public var beneficiaryGeographicAddressCountry: String?
        public var beneficiaryGeographicAddressPostCode: String?
        public var beneficiaryGeographicAddressStreetName: String?
        public var beneficiaryGeographicAddressTownName: String?
        public var beneficiaryGivenName: String?
        public var beneficiaryIsSelfHosted: Bool?
        public var beneficiaryManualEntry: Alpaca.Trading.TravelRuleManualEntry?
        public var beneficiaryVaspId: String?

        public init(
            beneficiaryCountryOfResidence: String? = nil,
            beneficiaryEntityName: String? = nil,
            beneficiaryFamilyName: String? = nil,
            beneficiaryGeographicAddressBuildingNumber: String? = nil,
            beneficiaryGeographicAddressCountry: String? = nil,
            beneficiaryGeographicAddressPostCode: String? = nil,
            beneficiaryGeographicAddressStreetName: String? = nil,
            beneficiaryGeographicAddressTownName: String? = nil,
            beneficiaryGivenName: String? = nil,
            beneficiaryIsSelfHosted: Bool? = nil,
            beneficiaryManualEntry: Alpaca.Trading.TravelRuleManualEntry? = nil,
            beneficiaryVaspId: String? = nil
        ) {
            self.beneficiaryCountryOfResidence = beneficiaryCountryOfResidence
            self.beneficiaryEntityName = beneficiaryEntityName
            self.beneficiaryFamilyName = beneficiaryFamilyName
            self.beneficiaryGeographicAddressBuildingNumber = beneficiaryGeographicAddressBuildingNumber
            self.beneficiaryGeographicAddressCountry = beneficiaryGeographicAddressCountry
            self.beneficiaryGeographicAddressPostCode = beneficiaryGeographicAddressPostCode
            self.beneficiaryGeographicAddressStreetName = beneficiaryGeographicAddressStreetName
            self.beneficiaryGeographicAddressTownName = beneficiaryGeographicAddressTownName
            self.beneficiaryGivenName = beneficiaryGivenName
            self.beneficiaryIsSelfHosted = beneficiaryIsSelfHosted
            self.beneficiaryManualEntry = beneficiaryManualEntry
            self.beneficiaryVaspId = beneficiaryVaspId
        }
    }
}
