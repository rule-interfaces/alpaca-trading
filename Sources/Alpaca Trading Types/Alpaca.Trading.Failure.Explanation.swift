public import Alpaca
import Coder_Macros
import IETF_RFC_8259
public import JSON
public import JSON_Macros

extension Alpaca.Trading.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        @Named("code")
        public var value: JSON?
        public var message: String?

        public init(value: JSON? = nil, message: String? = nil) {
            self.value = value
            self.message = message
        }
    }
}

extension Alpaca.Trading.Failure.Explanation {
    public init(code: String?, message: String?) {
        self.init(value: code.map { code in Int64(code).map { JSON.number($0) } ?? .string(code) }, message: message)
    }

    public var code: String? {
        value?.value.string ?? value?.value.number.map { "\($0)" }
    }
}
