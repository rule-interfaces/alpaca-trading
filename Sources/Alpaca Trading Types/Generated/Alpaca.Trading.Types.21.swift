public import JSON
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PositionClosedResponse: Hashable, Sendable, JSON.Coded {
        public var status: Int64
        public var symbol: String
        public var body: Alpaca.Trading.PositionClosedResponse.Body?

        public init(status: Int64, symbol: String, body: Alpaca.Trading.PositionClosedResponse.Body? = nil) {
            self.status = status
            self.symbol = symbol
            self.body = body
        }
    }
}

extension Alpaca.Trading.PositionClosedResponse.Body {
    public static var coder: Alpaca.Trading.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Alpaca.Trading.has(json, ["type", "time_in_force"]) { return .order(try Alpaca.Trading.Order.coder.parse(json: json)) }
                if json.isObject && Alpaca.Trading.has(json, ["code", "message"]) { return .closePositionError(try Alpaca.Trading.ClosePositionError.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .order(let value): try Alpaca.Trading.Order.coder.json(value)
                case .closePositionError(let value): try Alpaca.Trading.ClosePositionError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Alpaca.Trading.PositionClosedResponse {
    public enum Body: Hashable, Sendable, JSON.Coded {
        indirect case order(Alpaca.Trading.Order)
        indirect case closePositionError(Alpaca.Trading.ClosePositionError)
        case other(JSON)
    }
}
