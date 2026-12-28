public import Alpaca
public import Alpaca_Trading_Types
public import IETF_RFC_9110

extension Alpaca.Trading {
    @frozen public struct Key: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Alpaca.Trading.Key: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Alpaca.Trading.Key: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Alpaca.Trading.Key {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "APCA-API-KEY-ID") }
}
