#if (os(macOS) || os(Linux)) && !DEBUG
    import Alpaca_Trading_Types
    import Benchmark
    import Byte
    import JSON
    import Testing

    extension Allocations {
        private static func read<Value: JSON.Coded>(_ text: Swift.String) throws -> Value {
            try Value(jsonString: text)
        }

        private static func contract() throws -> Alpaca.Trading.OptionContract {
            try read(
                #"{"expiration_date":"2026-12-18","id":"904837e3-3b76-47ec-b432-046db621571b","multiplier":"100","name":"AAPL","ppind":true,"size":"100","status":"active","strike_price":"150","style":"american","symbol":"AAPL261218C00150000","tradable":true,"type":"call","underlying_asset_id":"904837e3-3b76-47ec-b432-046db621571b","underlying_symbol":"AAPL"}"#
            )
        }

        @Test
        func `An option contract`() throws {
            let value = try Self.contract()
            Self.record(
                "Alpaca.Trading.OptionContract.init(expirationDate:id:multiplier:name:ppind:size:status:strikePrice:style:symbol:tradable:type:underlyingAssetId:underlyingSymbol:closePrice:closePriceDate:deliverables:openInterest:openInterestDate:rootSymbol:)",
                expected: 0
            ) {
                Benchmark.consume(
                    Alpaca.Trading.OptionContract(
                        expirationDate: value.expirationDate,
                        id: value.id,
                        multiplier: value.multiplier,
                        name: value.name,
                        ppind: value.ppind,
                        size: value.size,
                        status: value.status,
                        strikePrice: value.strikePrice,
                        style: value.style,
                        symbol: value.symbol,
                        tradable: value.tradable,
                        type: value.type,
                        underlyingAssetId: value.underlyingAssetId,
                        underlyingSymbol: value.underlyingSymbol
                    )
                )
            }
        }

        @Test
        func `A page of option contracts`() throws {
            let contracts = [try Self.contract()]
            Self.record("Alpaca.Trading.OptionContractsResponse.init(optionContracts:nextPageToken:)", expected: 0) {
                Benchmark.consume(Alpaca.Trading.OptionContractsResponse(optionContracts: contracts))
            }
        }

        @Test
        func `The detail of a trade`() throws {
            let value: Alpaca.Trading.ActivityTradeDetail = try Self.read(
                #"{"asset_id":"904837e3-3b76-47ec-b432-046db621571b","cum_qty":"2","execution_type":"fill","leaves_qty":"0","order_id":"904837e3-3b76-47ec-b432-046db621571b","order_status":"filled","side":"buy","symbol":"AAPL"}"#
            )
            Self.record(
                "Alpaca.Trading.ActivityTradeDetail.init(assetId:cumQty:executionType:leavesQty:orderId:orderStatus:side:symbol:clientOrderId:commission:cusip:settlementCurrency:)",
                expected: 0
            ) {
                Benchmark.consume(
                    Alpaca.Trading.ActivityTradeDetail(
                        assetId: value.assetId,
                        cumQty: value.cumQty,
                        executionType: value.executionType,
                        leavesQty: value.leavesQty,
                        orderId: value.orderId,
                        orderStatus: value.orderStatus,
                        side: value.side,
                        symbol: value.symbol
                    )
                )
            }
        }

        @Test
        func `The values of a position in dollars`() throws {
            let value: Alpaca.Trading.USDPositionValues = try Self.read(
                #"{"avg_entry_price":"100","cost_basis":"500","change_today":"0.1","current_price":"120","lastday_price":"119","market_value":"600","unrealized_intraday_pl":"10","unrealized_intraday_plpc":"0.1","unrealized_pl":"100","unrealized_plpc":"0.2"}"#
            )
            Self.record(
                "Alpaca.Trading.USDPositionValues.init(avgEntryPrice:costBasis:changeToday:currentPrice:lastdayPrice:marketValue:unrealizedIntradayPl:unrealizedIntradayPlpc:unrealizedPl:unrealizedPlpc:)",
                expected: 0
            ) {
                Benchmark.consume(
                    Alpaca.Trading.USDPositionValues(
                        avgEntryPrice: value.avgEntryPrice,
                        costBasis: value.costBasis,
                        changeToday: value.changeToday,
                        currentPrice: value.currentPrice,
                        lastdayPrice: value.lastdayPrice,
                        marketValue: value.marketValue,
                        unrealizedIntradayPl: value.unrealizedIntradayPl,
                        unrealizedIntradayPlpc: value.unrealizedIntradayPlpc,
                        unrealizedPl: value.unrealizedPl,
                        unrealizedPlpc: value.unrealizedPlpc
                    )
                )
            }
        }

        private static func parse(_ alternatives: Alpaca.Trading.Alternatives<Bool>, _ bytes: borrowing Swift.Span<Byte>) {
            var input = JSON.Span.Stream(bytes)
            do throws(JSON.Error) {
                Benchmark.consume(try alternatives.parse(&input))
            } catch {}
        }

        @Test
        func `A choice read from a stream`() {
            let alternatives = Alpaca.Trading.Alternatives<Bool>(read: { $0.isNull }, write: { _ in JSON.number(0) })
            let bytes = "null".utf8.map(Byte.init(bitPattern:))
            Self.record("Alpaca.Trading.Alternatives.parse(_:)", expected: 0) {
                Self.parse(alternatives, bytes.span)
            }
        }
    }
#endif
