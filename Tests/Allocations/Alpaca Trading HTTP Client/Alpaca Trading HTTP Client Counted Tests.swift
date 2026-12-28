#if (os(macOS) || os(Linux)) && !DEBUG
    import Alpaca_Trading
    import Alpaca_Trading_HTTP_Client
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Origin of an account`() {
            Self.record("Alpaca.Trading.origin(of:)", expected: 2) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Alpaca.Trading.origin(of: .paper))
                } catch {}
            }
        }

        @Test
        func `Client with the key and the secret`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://paper-api.alpaca.markets")
            let key: Alpaca.Trading.Key = "key"
            let secret: Alpaca.Trading.Secret = "secret"
            Self.record("Alpaca.Trading.client(at:key:secret:over:)", expected: 15) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Alpaca.Trading.client(at: origin, key: key, secret: secret, over: network))
                } catch {}
            }
        }
    }
#endif
