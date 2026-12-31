import Alpaca_Trading
import Testing

@Suite struct `Alpaca.Trading.Key Tests` {}

extension `Alpaca.Trading.Key Tests` {
    @Test(arguments: ["PKEXAMPLE", ""])
    func `a key made from a string is written as that string`(text: Swift.String) {
        let key = Alpaca.Trading.Key(text)

        #expect(key.description == text)
        #expect(key == Alpaca.Trading.Key(rawValue: text))
    }
}
