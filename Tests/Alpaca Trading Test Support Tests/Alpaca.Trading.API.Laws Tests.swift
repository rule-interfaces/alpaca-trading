import Alpaca_Trading
import Alpaca_Trading_Test_Support
import Byte
import Testing

@Suite struct `Alpaca.Trading.API.Laws Tests` {}

extension `Alpaca.Trading.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let id = "904837e3-3b76-47ec-b432-046db621571b"
        let call: Alpaca.Trading.API.Call = .v2(.watchlists(.get(watchlistId: .init(text: id))))
        let api = Alpaca.Trading.API(sending: { request in
            guard request.target.reference == "/v2/watchlists/\(id)" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(
                status: .ok,
                headers: [],
                content: #"{"id":"\#(id)","account_id":"\#(id)","name":"Tech","created_at":"2026-01-01T00:00:00Z","updated_at":"2026-01-01T00:00:00Z"}"#.utf8.map(Byte.init(bitPattern:))
            )
        })

        #expect(try Alpaca.Trading.API.router.request(for: call).target.reference == "/v2/watchlists/\(id)")
        #expect(try Alpaca.Trading.API.Laws.reads(call))
        #expect(try await Alpaca.Trading.Path(api).v2.watchlist(.init(text: id)).get().name == "Tech")
    }
}
