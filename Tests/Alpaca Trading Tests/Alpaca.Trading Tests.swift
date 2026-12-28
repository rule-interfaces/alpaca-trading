#if HTTPClient
    import Alpaca_Trading
    import Alpaca_Trading_HTTP_Client
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Alpaca.Trading Tests` {}

    extension `Alpaca.Trading Tests` {
        private static func sent(_ environment: Alpaca.Trading.Environment) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .noContent)
            }
            let client = try Alpaca.Trading.client(at: Alpaca.Trading.origin(of: environment), key: "key", secret: "secret", over: network)
            try await Alpaca.Trading.Path(Alpaca.Trading.API(over: client)).v2.order(.init(text: "904837e3-3b76-47ec-b432-046db621571b")).delete()
            return try #require(asked.withLock { $0.first })
        }

        @Test
        func `the client sends a whole request to the paper account, with the key and the secret`() async throws {
            let request = try await Self.sent(.paper)

            #expect(request.method == .delete)
            #expect(request.target.reference == "https://paper-api.alpaca.markets/v2/orders/904837e3-3b76-47ec-b432-046db621571b")
            #expect(request.headers[Alpaca.Trading.Key.field].map(\.text) == ["key"])
            #expect(request.headers[Alpaca.Trading.Secret.field].map(\.text) == ["secret"])
        }

        @Test
        func `the live account has its own address`() async throws {
            let request = try await Self.sent(.live)

            #expect(request.target.reference == "https://api.alpaca.markets/v2/orders/904837e3-3b76-47ec-b432-046db621571b")
        }
    }
#endif
