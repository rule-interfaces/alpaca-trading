public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VASP: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var address: String?
        public var city: String?
        public var country: String?
        public var did: String?
        @Named("emailDomain")
        public var emailDomain: String?
        @Named("postalCode")
        public var postalCode: String?
        public var state: String?
        public var website: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            id: String,
            name: String,
            address: String? = nil,
            city: String? = nil,
            country: String? = nil,
            did: String? = nil,
            emailDomain: String? = nil,
            postalCode: String? = nil,
            state: String? = nil,
            website: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.id = id
            self.name = name
            self.address = address
            self.city = city
            self.country = country
            self.did = did
            self.emailDomain = emailDomain
            self.postalCode = postalCode
            self.state = state
            self.website = website
        }
    }
}
