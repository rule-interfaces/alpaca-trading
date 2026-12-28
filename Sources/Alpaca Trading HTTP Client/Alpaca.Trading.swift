#if HTTPClient
    public import Alpaca
    public import Alpaca_Trading
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110

    extension Alpaca.Trading {
        public static func origin(of environment: Alpaca.Trading.Environment) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            switch environment {
            case .paper: try IETF.RFC.`3986`.URI("https://paper-api.alpaca.markets")
            case .live: try IETF.RFC.`3986`.URI("https://api.alpaca.markets")
            }
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: Alpaca.Trading.Key,
            secret: Alpaca.Trading.Secret,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            client
                .origin(origin)
                .header(IETF.RFC.`9110`.Field(name: Alpaca.Trading.Key.field, value: try .init(key.description)))
                .header(IETF.RFC.`9110`.Field(name: Alpaca.Trading.Secret.field, value: try .init(secret.description)))
        }
    }
#endif
