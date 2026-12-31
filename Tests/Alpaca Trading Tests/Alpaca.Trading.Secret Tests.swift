import Alpaca_Trading
import Testing

@Suite struct `Alpaca.Trading.Secret Tests` {}

extension `Alpaca.Trading.Secret Tests` {
    @Test(arguments: ["example-secret", ""])
    func `a secret made from a string is written as that string`(text: Swift.String) {
        let secret = Alpaca.Trading.Secret(text)

        #expect(secret.description == text)
        #expect(secret == Alpaca.Trading.Secret(rawValue: text))
    }
}
