import Alpaca_Trading
import Alpaca_Trading_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Alpaca.Trading.API Tests` {}

extension `Alpaca.Trading.API Tests` {
    static let id = "904837e3-3b76-47ec-b432-046db621571b"

    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String = "") -> Alpaca.Trading.Path {
        Alpaca.Trading.Path(
            Alpaca.Trading.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test(arguments: [
        #"{"limit_price":"2100","qty":"0.02","side":"buy","symbol":"ETH/USD","time_in_force":"gtc","type":"limit"}"#,
        #"{"limit_price":"150","qty":"2","side":"buy","symbol":"AAPL","time_in_force":"gtc","type":"limit"}"#,
        #"{"event_outcome":"yes","limit_price":"0.65","qty":"10","side":"buy","symbol":"KXFED-26DEC-T4.00","time_in_force":"day","type":"limit"}"#,
        #"{"notional":"500","side":"buy","symbol":"FI111225","time_in_force":"gtc","type":"market"}"#,
        #"{"legs":[{"position_intent":"buy_to_open","ratio_qty":"3","side":"buy","symbol":"AAPL241213C00250000"},{"position_intent":"sell_to_open","ratio_qty":"1","side":"sell","symbol":"AAPL241213C00260000"}],"limit_price":"10","order_class":"mleg","qty":"3","time_in_force":"day","type":"limit"}"#,
        #"{"limit_price":"10","qty":"2","side":"buy","symbol":"AAPL250620C00100000","time_in_force":"day","type":"limit"}"#,
    ])
    func `the examples of a new order are read and written back`(example: Swift.String) throws {
        let request = try Alpaca.Trading.API.V2.Orders.Request.Create.coder.parse(json: Self.json(example))
        let call = Alpaca.Trading.API.Call.v2(.orders(.create(.init(request))))
        let sent = try Alpaca.Trading.API.router.request(for: call)

        #expect(sent.method == .post)
        #expect(sent.target.reference == "/v2/orders")
        let bytes = sent.content ?? []
        #expect(try Alpaca.Trading.API.V2.Orders.Request.Create.coder.parse(bytes.span) == request)
        #expect(try Set(Self.members(Self.json(Self.text(sent.content))).keys) == Set(Self.members(Self.json(example)).keys))
        #expect(try Alpaca.Trading.API.Laws.reads(call))
    }

    @Test
    func `the example of a bracket order is read with its legs`() async throws {
        let order = try await Self.answering(
            .ok,
            #"{"asset_class":"us_equity","asset_id":"b0b6dd9d-8b9b-48a9-ba46-b9d54906e415","canceled_at":null,"client_order_id":"5c2e8f1a-9d4b-4a7e-8c3f-6b1d0e9a2f47","created_at":"2026-09-28T14:30:12.418372Z","expired_at":null,"extended_hours":false,"failed_at":null,"filled_at":null,"filled_avg_price":null,"filled_qty":"0","group_id":"3f1c2b7e-8d4a-4c6e-9f2a-5b7d1e0c9a84","group_role":"entry","hwm":null,"id":"b7d0e2c1-6a4f-4d3b-9e8a-2c5f1a7b9d30","legs":[{"asset_class":"us_equity","asset_id":"b0b6dd9d-8b9b-48a9-ba46-b9d54906e415","canceled_at":null,"client_order_id":"2d7e9b41-5f3a-4c8e-a1b6-9e0d3c7f2a58","created_at":"2026-09-28T14:30:12.418372Z","expired_at":null,"extended_hours":false,"failed_at":null,"filled_at":null,"filled_avg_price":null,"filled_qty":"0","group_id":"3f1c2b7e-8d4a-4c6e-9f2a-5b7d1e0c9a84","group_role":"take_profit","hwm":null,"id":"c4a9f3e8-1b2d-4e6f-8a7c-5d3e2f1b0a96","legs":null,"limit_price":"170","notional":null,"order_class":"bracket","order_type":"limit","position_intent":"sell_to_close","qty":"10","replaced_at":null,"replaced_by":null,"replaces":null,"side":"sell","source":null,"status":"held","stop_price":null,"submitted_at":"2026-09-28T14:30:12.402119Z","subtag":null,"symbol":"AAPL","time_in_force":"gtc","trail_percent":null,"trail_price":null,"type":"limit","updated_at":"2026-09-28T14:30:12.418372Z"},{"asset_class":"us_equity","asset_id":"b0b6dd9d-8b9b-48a9-ba46-b9d54906e415","canceled_at":null,"client_order_id":"8a4c1f6e-3b9d-4e2a-b7c5-1f0e9d8a6b34","created_at":"2026-09-28T14:30:12.418372Z","expired_at":null,"extended_hours":false,"failed_at":null,"filled_at":null,"filled_avg_price":null,"filled_qty":"0","group_id":"3f1c2b7e-8d4a-4c6e-9f2a-5b7d1e0c9a84","group_role":"stop_loss","hwm":null,"id":"e2f8b1a6-7c3d-4a5e-9b8f-0d1c6a4e3b72","legs":null,"limit_price":null,"notional":null,"order_class":"bracket","order_type":"stop","position_intent":"sell_to_close","qty":"10","replaced_at":null,"replaced_by":null,"replaces":null,"side":"sell","source":null,"status":"held","stop_price":"140","submitted_at":"2026-09-28T14:30:12.402119Z","subtag":null,"symbol":"AAPL","time_in_force":"gtc","trail_percent":null,"trail_price":null,"type":"stop","updated_at":"2026-09-28T14:30:12.418372Z"}],"limit_price":"150","notional":null,"order_class":"bracket","order_type":"limit","position_intent":"buy_to_open","qty":"10","replaced_at":null,"replaced_by":null,"replaces":null,"side":"buy","source":null,"status":"accepted","stop_price":null,"submitted_at":"2026-09-28T14:30:12.402119Z","subtag":null,"symbol":"AAPL","time_in_force":"gtc","trail_percent":null,"trail_price":null,"type":"limit","updated_at":"2026-09-28T14:30:12.418372Z"}"#
        ).v2.order(.init(text: Self.id)).get()

        #expect(order.orderClass == .bracket)
        #expect(order.legs?.count == 2)
        #expect(order.limitPrice == "150")
    }

    @Test
    func `the examples of a position and an account are read`() async throws {
        let position = try await Self.answering(
            .ok,
            #"{"asset_class":"us_equity","asset_id":"904837e3-3b76-47ec-b432-046db621571b","asset_marginable":true,"avg_entry_price":"100.0","change_today":"0.0084","cost_basis":"500.0","current_price":"120.0","exchange":"NASDAQ","lastday_price":"119.0","market_value":"600.0","qty":"5","qty_available":"4","side":"long","symbol":"AAPL","unrealized_intraday_pl":"10.0","unrealized_intraday_plpc":"0.0084","unrealized_pl":"100.0","unrealized_plpc":"0.20"}"#
        ).v2.position("AAPL").get()
        let account = try await Self.answering(
            .ok,
            #"{"account_blocked":false,"account_number":"010203ABCD","balance_asof":"2023-09-27","buying_power":"262113.632","cash":"-23140.2","created_at":"2019-06-12T22:47:07.99658Z","currency":"USD","equity":"103820.56","id":"e6fe16f3-64a4-4921-8928-cadf02f92f98","initial_margin":"63480.38","intraday_adjustments":"0","last_equity":"103529.24","last_maintenance_margin":"38000.832","long_market_value":"126960.76","maintenance_margin":"38088.228","multiplier":"4","options_approved_level":2,"options_buying_power":"40340.18","options_trading_level":1,"pending_reg_taf_fees":"0","portfolio_value":"103820.56","regt_buying_power":"80680.36","short_market_value":"0","shorting_enabled":true,"sma":"0","status":"ACTIVE","trade_suspended_by_user":false,"trading_blocked":false,"transfers_blocked":false}"#
        ).v2.account.get()

        #expect(position.symbol == "AAPL")
        #expect(position.qty == "5")
        #expect(account.accountNumber == "010203ABCD")
    }

    @Test
    func `a fill and another activity of the account are told apart`() async throws {
        let activities = try await Self.answering(
            .ok,
            #"[{"activity_type":"FILL","cum_qty":"2","id":"20220202135509981::2d7be4ff-d1f3-43e9-856a-0f5cf5c5088e","leaves_qty":"0","order_id":"b5abe576-6a8a-49f3-a353-46b72c1ccae9","order_status":"filled","price":"174.78","qty":"2","side":"buy","symbol":"AAPL","transaction_time":"2022-02-02T18:55:09.981482Z","type":"fill"},{"activity_sub_type":"SDIV","activity_type":"DIV","created_at":"2021-05-10T14:01:04.650275Z","currency":"USD","date":"2019-08-01","id":"20190801011955195::5f596936-6f23-4cef-bdf1-3806aae57dbf","net_amount":"1.02","per_share_amount":"0.51","qty":"2","status":"executed","symbol":"T"}]"#
        ).v2.account.activities.list()

        guard activities.count == 2, case .tradingActivity(let fill) = activities[0], case .nonTradeActivity(let dividend) = activities[1] else {
            Issue.record("the two kinds are not told apart")
            return
        }
        #expect(fill.cumQty == "2")
        #expect(dividend.netAmount == "1.02")
    }

    @Test
    func `a symbol is taken off a watchlist at its own address`() async throws {
        let api = Alpaca.Trading.API(sending: { request in
            guard request.method == .delete, request.target.reference == "/v2/watchlists/\(Self.id)/AAPL" else {
                return HTTP.Router.Response(status: .notFound)
            }
            let body = #"{"id":"\#(Self.id)","account_id":"\#(Self.id)","name":"Tech","created_at":"2026-01-01T00:00:00Z","updated_at":"2026-01-01T00:00:00Z"}"#
            return HTTP.Router.Response(status: .ok, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try await Alpaca.Trading.Path(api).v2.watchlistSymbol(.init(text: Self.id), "AAPL").delete().name == "Tech")
    }

    @Test
    func `the activities of one type name it in the address`() async throws {
        let api = Alpaca.Trading.API(sending: { request in
            guard request.target.reference == "/v2/account/activities/FILL" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"[]"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try await Alpaca.Trading.Path(api).v2.account.activityType("FILL").list().isEmpty)
    }

    @Test
    func `wallets are one wallet for an asset and a list without one`() async throws {
        let one = try await Self.answering(.ok, #"{"chain":"ETH","address":"0x1"}"#).v2.wallets.get(asset: "USDC")
        let all = try await Self.answering(.ok, #"[{"chain":"ETH","address":"0x1"},{"chain":"BTC","address":"b1"}]"#).v2.wallets.get()

        guard case .cryptoWallet(let wallet) = one, case .list(let wallets) = all else {
            Issue.record("the two replies are not told apart")
            return
        }
        #expect(wallet.address == "0x1")
        #expect(wallets.count == 2)
    }

    @Test(arguments: [
        (Alpaca.Trading.API.Call.v2(.watchlists(.get(watchlistId: .init(text: id)))), "/v2/watchlists/\(id)"),
        (Alpaca.Trading.API.Call.v2(.ordersByClientOrderId(.get(.init(.init(clientOrderId: "a"))))), "/v2/orders:by_client_order_id?client_order_id=a"),
        (Alpaca.Trading.API.Call.v2(.positions(.exercise(symbolOrAssetId: "AAPL"))), "/v2/positions/AAPL/exercise"),
        (Alpaca.Trading.API.Call.v3(.clock(.get(.init()))), "/v3/clock"),
    ])
    func `calls with similar addresses are each read back`(call: Alpaca.Trading.API.Call, reference: Swift.String) throws {
        #expect(try Alpaca.Trading.API.router.request(for: call).target.reference == reference)
        #expect(try Alpaca.Trading.API.Laws.reads(call))
    }

    @Test(
        arguments: [
            (#"{"code":40310000,"message":"insufficient buying power"}"#, "40310000", "insufficient buying power"),
            (#"{"code":"easy_to_borrow","message":"no locate is needed"}"#, "easy_to_borrow", "no locate is needed"),
            (#"{"message":"Internal Server Error"}"#, nil, "Internal Server Error"),
            ("Bad Gateway", nil, nil),
        ] as [(Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal gives Alpaca's code and words`(body: Swift.String, code: Swift.String?, reason: Swift.String?) async {
        let api = Self.answering(.forbidden, body)

        await #expect(throws: Alpaca.Trading.Failure.refused(.forbidden, code: code, reason: reason)) {
            _ = try await api.v2.account.get()
        }
    }

    @Test(arguments: ["40310000", "easy_to_borrow"])
    func `a refusal is written as it is read`(code: Swift.String) throws {
        let failure = Alpaca.Trading.Failure.refused(.badRequest, code: code, reason: "no")
        var response = HTTP.Router.Response(status: .ok)
        try Alpaca.Trading.Failure.refusal.serialize(failure, into: &response)

        #expect(try Alpaca.Trading.Failure.refusal.parse(&response) == failure)
    }
}

extension `Alpaca.Trading.API Tests` {
    struct Lost: Swift.Error {}

    struct Wire: HTTP.Transport {
        var chunks: [[Byte]]

        func send(_ request: HTTP.Router.Request) async throws(Lost) -> HTTP.Router.Response {
            .init(status: .ok, content: Array(chunks.joined()))
        }

        func stream(_ request: HTTP.Router.Request) async throws(Lost) -> HTTP.Message.Response<AsyncThrowingStream<[Byte], any Swift.Error>> {
            let chunks = chunks
            let fields = [HTTP.Field(name: .init(unchecked: "Content-Type"), value: .init(unchecked: "text/event-stream"))]
            return .init(
                status: .ok,
                headers: .init(fields),
                content: AsyncThrowingStream { continuation in
                    for chunk in chunks { continuation.yield(chunk) }
                    continuation.finish()
                }
            )
        }
    }

    @Test
    func `the events of the account arrive one by one, and a comment is none`() async throws {
        let event =
            #"{"activity_type":"FEE","at":"2026-09-28T14:30:12Z","currency":"USD","event_id":"01K0000000000000000000000A","executed_at":"2026-09-28T14:30:12Z","ref_id":"r","settle_date":"2026-09-29","status":"executed","details":{"system_date":"2026-09-28","cusip":"037833100"}}"#
        let wire = Wire(chunks: [": you are reading too slowly\n\ndata: \(event)\n\n"].map { $0.utf8.map(Byte.init(bitPattern:)) })
        var events = 0

        for try await part in try await Alpaca.Trading.Path(Alpaca.Trading.API(over: wire)).v2beta1.events.activities.subscribe() {
            guard case .activityNonTradeDetail(let detail) = part.details else {
                Issue.record("read as a trade")
                return
            }
            #expect(detail.cusip == "037833100")
            events += 1
        }

        #expect(events == 1)
    }
}
