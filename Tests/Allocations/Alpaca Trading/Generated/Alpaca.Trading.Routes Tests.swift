#if (os(macOS) || os(Linux)) && !DEBUG
    import Alpaca_Trading
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AlpacaTradingContracts.API.V1.Locates.Quotes.Get.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V1.Locates.Quotes.Get.route) }
            Self.record("AlpacaTradingContracts.API.V1.Locates.List.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V1.Locates.List.route) }
            Self.record("AlpacaTradingContracts.API.V1.Locates.Create.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V1.Locates.Create.route) }
            Self.record("AlpacaTradingContracts.API.V1.Locates.Get.route", expected: 3) { Benchmark.consume(AlpacaTradingContracts.API.V1.Locates.Get.route) }
            Self.record("AlpacaTradingContracts.API.V2beta1.Events.Activities.Subscribe.route", expected: 2) {
                Benchmark.consume(AlpacaTradingContracts.API.V2beta1.Events.Activities.Subscribe.route)
            }
            Self.record("AlpacaTradingContracts.API.V2.Account.Activities.ListQuery.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Account.Activities.ListQuery.route) }
            Self.record("AlpacaTradingContracts.API.V2.Account.Activities.ListActivityType.route", expected: 2) {
                Benchmark.consume(AlpacaTradingContracts.API.V2.Account.Activities.ListActivityType.route)
            }
            Self.record("AlpacaTradingContracts.API.V2.Account.Configurations.Get.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Account.Configurations.Get.route) }
            Self.record("AlpacaTradingContracts.API.V2.Account.Configurations.Update.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Account.Configurations.Update.route) }
            Self.record("AlpacaTradingContracts.API.V2.Account.Portfolio.History.Get.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Account.Portfolio.History.Get.route) }
            Self.record("AlpacaTradingContracts.API.V2.Account.Get.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Account.Get.route) }
            Self.record("AlpacaTradingContracts.API.V2.Assets.List.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Assets.List.route) }
            Self.record("AlpacaTradingContracts.API.V2.Assets.Get.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Assets.Get.route) }
            Self.record("AlpacaTradingContracts.API.V2.Calendar.List.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Calendar.List.route) }
            Self.record("AlpacaTradingContracts.API.V2.Clock.Get.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Clock.Get.route) }
            Self.record("AlpacaTradingContracts.API.V2.CorporateActions.Announcements.List.route", expected: 3) {
                Benchmark.consume(AlpacaTradingContracts.API.V2.CorporateActions.Announcements.List.route)
            }
            Self.record("AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Get.route", expected: 3) {
                Benchmark.consume(AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Get.route)
            }
            Self.record("AlpacaTradingContracts.API.V2.Options.Contracts.List.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Options.Contracts.List.route) }
            Self.record("AlpacaTradingContracts.API.V2.Options.Contracts.Get.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Options.Contracts.Get.route) }
            Self.record("AlpacaTradingContracts.API.V2.Orders.List.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Orders.List.route) }
            Self.record("AlpacaTradingContracts.API.V2.Orders.Create.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Orders.Create.route) }
            Self.record("AlpacaTradingContracts.API.V2.Orders.Delete.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Orders.Delete.route) }
            Self.record("AlpacaTradingContracts.API.V2.Orders.Get.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Orders.Get.route) }
            Self.record("AlpacaTradingContracts.API.V2.Orders.Replace.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Orders.Replace.route) }
            Self.record("AlpacaTradingContracts.API.V2.Orders.DeleteOrderId.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Orders.DeleteOrderId.route) }
            Self.record("AlpacaTradingContracts.API.V2.OrdersByClientOrderId.Get.route", expected: 3) { Benchmark.consume(AlpacaTradingContracts.API.V2.OrdersByClientOrderId.Get.route) }
            Self.record("AlpacaTradingContracts.API.V2.Positions.List.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Positions.List.route) }
            Self.record("AlpacaTradingContracts.API.V2.Positions.DeleteQuery.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Positions.DeleteQuery.route) }
            Self.record("AlpacaTradingContracts.API.V2.Positions.Get.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Positions.Get.route) }
            Self.record("AlpacaTradingContracts.API.V2.Positions.DeleteSymbolOrAssetId.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Positions.DeleteSymbolOrAssetId.route) }
            Self.record("AlpacaTradingContracts.API.V2.Positions.Exercise.route", expected: 3) { Benchmark.consume(AlpacaTradingContracts.API.V2.Positions.Exercise.route) }
            Self.record("AlpacaTradingContracts.API.V2.Positions.DoNotExercise.route", expected: 3) { Benchmark.consume(AlpacaTradingContracts.API.V2.Positions.DoNotExercise.route) }
            Self.record("AlpacaTradingContracts.API.V2.Tokenization.Mint.Create.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Tokenization.Mint.Create.route) }
            Self.record("AlpacaTradingContracts.API.V2.Tokenization.Requests.List.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Tokenization.Requests.List.route) }
            Self.record("AlpacaTradingContracts.API.V2.Tokenization.Requests.Get.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Tokenization.Requests.Get.route) }
            Self.record("AlpacaTradingContracts.API.V2.Tokenization.RequestsByClientRequestId.Get.route", expected: 3) {
                Benchmark.consume(AlpacaTradingContracts.API.V2.Tokenization.RequestsByClientRequestId.Get.route)
            }
            Self.record("AlpacaTradingContracts.API.V2.Wallets.Fees.Estimate.Get.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Wallets.Fees.Estimate.Get.route) }
            Self.record("AlpacaTradingContracts.API.V2.Wallets.Transfers.List.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Wallets.Transfers.List.route) }
            Self.record("AlpacaTradingContracts.API.V2.Wallets.Transfers.Get.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Wallets.Transfers.Get.route) }
            Self.record("AlpacaTradingContracts.API.V2.Wallets.TravelRule.Vasps.List.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Wallets.TravelRule.Vasps.List.route) }
            Self.record("AlpacaTradingContracts.API.V2.Wallets.Whitelists.TravelRuleInfo.Update.route", expected: 3) {
                Benchmark.consume(AlpacaTradingContracts.API.V2.Wallets.Whitelists.TravelRuleInfo.Update.route)
            }
            Self.record("AlpacaTradingContracts.API.V2.Wallets.Whitelists.List.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Wallets.Whitelists.List.route) }
            Self.record("AlpacaTradingContracts.API.V2.Wallets.Whitelists.Create.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Wallets.Whitelists.Create.route) }
            Self.record("AlpacaTradingContracts.API.V2.Wallets.Whitelists.Delete.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Wallets.Whitelists.Delete.route) }
            Self.record("AlpacaTradingContracts.API.V2.Wallets.Get.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Wallets.Get.route) }
            Self.record("AlpacaTradingContracts.API.V2.Watchlists.List.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Watchlists.List.route) }
            Self.record("AlpacaTradingContracts.API.V2.Watchlists.Create.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Watchlists.Create.route) }
            Self.record("AlpacaTradingContracts.API.V2.Watchlists.Get.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Watchlists.Get.route) }
            Self.record("AlpacaTradingContracts.API.V2.Watchlists.Add.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Watchlists.Add.route) }
            Self.record("AlpacaTradingContracts.API.V2.Watchlists.Update.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Watchlists.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("AlpacaTradingContracts.API.V2.Watchlists.DeleteWatchlistId.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V2.Watchlists.DeleteWatchlistId.route) }
            Self.record("AlpacaTradingContracts.API.V2.Watchlists.DeleteWatchlistIdSymbol.route", expected: 2) {
                Benchmark.consume(AlpacaTradingContracts.API.V2.Watchlists.DeleteWatchlistIdSymbol.route)
            }
            Self.record("AlpacaTradingContracts.API.V2.WatchlistsByName.Get.route", expected: 3) { Benchmark.consume(AlpacaTradingContracts.API.V2.WatchlistsByName.Get.route) }
            Self.record("AlpacaTradingContracts.API.V2.WatchlistsByName.Add.route", expected: 3) { Benchmark.consume(AlpacaTradingContracts.API.V2.WatchlistsByName.Add.route) }
            Self.record("AlpacaTradingContracts.API.V2.WatchlistsByName.Update.route", expected: 3) { Benchmark.consume(AlpacaTradingContracts.API.V2.WatchlistsByName.Update.route) }
            Self.record("AlpacaTradingContracts.API.V2.WatchlistsByName.Delete.route", expected: 3) { Benchmark.consume(AlpacaTradingContracts.API.V2.WatchlistsByName.Delete.route) }
            Self.record("AlpacaTradingContracts.API.V3.Calendar.Get.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V3.Calendar.Get.route) }
            Self.record("AlpacaTradingContracts.API.V3.Clock.Get.route", expected: 2) { Benchmark.consume(AlpacaTradingContracts.API.V3.Clock.Get.route) }
            Self.record("Alpaca.Trading.Joined.Fields.shape", expected: 2) { Benchmark.consume(Alpaca.Trading.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Alpaca.Trading.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(Alpaca.Trading.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Alpaca.Trading.Joined.Fields.parse(_:)", expected: 3) { do { Benchmark.consume(try Alpaca.Trading.Joined<Swift.Int64>.fields.parse(&node)) } catch {} }
            }
            do {
                var node = Form.Node.empty
                let joined: Alpaca.Trading.Joined<Swift.Int64> = [1, 2]
                Self.record("Alpaca.Trading.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Alpaca.Trading.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
