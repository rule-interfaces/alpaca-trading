import Alpaca_Trading
import HTTP
import HTTP_Router
import Testing

@Suite struct `Alpaca.Trading.Failure Tests` {}

extension `Alpaca.Trading.Failure Tests` {
    private struct Offline: Swift.Error {}

    @Test
    func `a request that never gets an answer is unreachable`() {
        #expect(Alpaca.Trading.Failure.unreachable(Offline()) == .unreachable)
    }

    @Test(arguments: [HTTP.Router.Error.mismatch, .unprintable])
    func `an answer that cannot be read is unreadable`(error: HTTP.Router.Error) {
        #expect(Alpaca.Trading.Failure.unreadable(error) == .unreadable)
    }
}
