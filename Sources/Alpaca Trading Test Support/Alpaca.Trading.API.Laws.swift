public import Alpaca_Trading

extension Alpaca.Trading.API {
    public enum Laws {}
}

extension Alpaca.Trading.API.Laws {
    public static func reads(_ call: Alpaca.Trading.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Alpaca.Trading.API.router)
    }
}
