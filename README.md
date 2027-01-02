# alpaca-trading

An unofficial interface for the Alpaca API. Not affiliated with or endorsed by Alpaca.

Use this package when a program trades, or manages a trading account, through Alpaca's Trading API.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/alpaca-trading", branch: "main")`
- `.product(name: "Alpaca Trading", package: "alpaca-trading")`
- `.product(name: "Alpaca Trading HTTP Client", package: "alpaca-trading")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Alpaca Trading Test Support", package: "alpaca-trading")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

`swift run --traits Generator "Alpaca Trading Generator" generate` writes the code again, and `coverage` in the place of `generate` lists what is missing.

## Products

- `Alpaca Trading` (library)
- `Alpaca Trading HTTP Client` (library)
- `Alpaca Trading Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Alpaca_Trading

- `Alpaca.Trading.API` (typealias)
- `Alpaca.Trading.Environment` (enum)
- `Alpaca.Trading.Joined` (struct)
- `Alpaca.Trading.Joined.Fields` (struct)
- `Alpaca.Trading.Joined.Fields.Buffer` (typealias)
- `Alpaca.Trading.Joined.Fields.Failure` (typealias)
- `Alpaca.Trading.Joined.Fields.Input` (typealias)
- `Alpaca.Trading.Joined.Fields.Output` (typealias)
- `Alpaca.Trading.Key` (struct)
- `Alpaca.Trading.Path` (struct)
- `Alpaca.Trading.Path.V1` (struct)
- `Alpaca.Trading.Path.V1.Locate` (struct)
- `Alpaca.Trading.Path.V1.Locates` (struct)
- `Alpaca.Trading.Path.V1.Locates.Quotes` (struct)
- `Alpaca.Trading.Path.V2` (struct)
- `Alpaca.Trading.Path.V2.Account` (struct)
- `Alpaca.Trading.Path.V2.Account.Activities` (struct)
- `Alpaca.Trading.Path.V2.Account.ActivityType` (struct)
- `Alpaca.Trading.Path.V2.Account.Configurations` (struct)
- `Alpaca.Trading.Path.V2.Account.Portfolio` (struct)
- `Alpaca.Trading.Path.V2.Account.Portfolio.History` (struct)
- `Alpaca.Trading.Path.V2.Asset` (struct)
- `Alpaca.Trading.Path.V2.Assets` (struct)
- `Alpaca.Trading.Path.V2.Calendar` (struct)
- `Alpaca.Trading.Path.V2.Clock` (struct)
- `Alpaca.Trading.Path.V2.CorporateActions` (struct)
- `Alpaca.Trading.Path.V2.CorporateActions.Announcement` (struct)
- `Alpaca.Trading.Path.V2.CorporateActions.Announcements` (struct)
- `Alpaca.Trading.Path.V2.Options` (struct)
- `Alpaca.Trading.Path.V2.Options.Contract` (struct)
- `Alpaca.Trading.Path.V2.Options.Contracts` (struct)
- `Alpaca.Trading.Path.V2.Order` (struct)
- `Alpaca.Trading.Path.V2.Orders` (struct)
- `Alpaca.Trading.Path.V2.OrdersByClientOrderId` (struct)
- `Alpaca.Trading.Path.V2.Position` (struct)
- `Alpaca.Trading.Path.V2.Positions` (struct)
- `Alpaca.Trading.Path.V2.Tokenization` (struct)
- `Alpaca.Trading.Path.V2.Tokenization.Mint` (struct)
- `Alpaca.Trading.Path.V2.Tokenization.Request` (struct)
- `Alpaca.Trading.Path.V2.Tokenization.Requests` (struct)
- `Alpaca.Trading.Path.V2.Tokenization.RequestsByClientRequestId` (struct)
- `Alpaca.Trading.Path.V2.Wallets` (struct)
- `Alpaca.Trading.Path.V2.Wallets.Fees` (struct)
- `Alpaca.Trading.Path.V2.Wallets.Fees.Estimate` (struct)
- `Alpaca.Trading.Path.V2.Wallets.Transfer` (struct)
- `Alpaca.Trading.Path.V2.Wallets.Transfers` (struct)
- `Alpaca.Trading.Path.V2.Wallets.TravelRule` (struct)
- `Alpaca.Trading.Path.V2.Wallets.TravelRule.Vasps` (struct)
- `Alpaca.Trading.Path.V2.Wallets.Whitelist` (struct)
- `Alpaca.Trading.Path.V2.Wallets.Whitelist.TravelRuleInfo` (struct)
- `Alpaca.Trading.Path.V2.Wallets.Whitelists` (struct)
- `Alpaca.Trading.Path.V2.Watchlist` (struct)
- `Alpaca.Trading.Path.V2.WatchlistSymbol` (struct)
- `Alpaca.Trading.Path.V2.Watchlists` (struct)
- `Alpaca.Trading.Path.V2.WatchlistsByName` (struct)
- `Alpaca.Trading.Path.V2beta1` (struct)
- `Alpaca.Trading.Path.V2beta1.Events` (struct)
- `Alpaca.Trading.Path.V2beta1.Events.Activities` (struct)
- `Alpaca.Trading.Path.V3` (struct)
- `Alpaca.Trading.Path.V3.Calendar` (struct)
- `Alpaca.Trading.Path.V3.Clock` (struct)
- `Alpaca.Trading.Path.V3.Market` (struct)
- `Alpaca.Trading.Secret` (struct)
- `AlpacaTradingContracts` (enum)
- `AlpacaTradingContracts.API` (struct)
- `AlpacaTradingContracts.API.Interface` (protocol)
- `AlpacaTradingContracts.API.V1` (struct)
- `AlpacaTradingContracts.API.V1.Interface` (protocol)
- `AlpacaTradingContracts.API.V1.Locates` (struct)
- `AlpacaTradingContracts.API.V1.Locates.Interface` (protocol)
- `AlpacaTradingContracts.API.V1.Locates.Quotes` (struct)
- `AlpacaTradingContracts.API.V1.Locates.Quotes.Interface` (protocol)
- `AlpacaTradingContracts.API.V1.Locates.Quotes.Request` (enum)
- `AlpacaTradingContracts.API.V1.Locates.Quotes.Request.GetQuery` (struct)
- `AlpacaTradingContracts.API.V1.Locates.Request` (enum)
- `AlpacaTradingContracts.API.V1.Locates.Request.Create` (struct)
- `AlpacaTradingContracts.API.V1.Locates.Request.CreateHeaders` (struct)
- `AlpacaTradingContracts.API.V1.Locates.Request.CreateHeaders.Values` (struct)
- `AlpacaTradingContracts.API.V1.Locates.Request.ListQuery` (struct)
- `AlpacaTradingContracts.API.V1.Locates.Request.ListQuery.Status` (enum)
- `AlpacaTradingContracts.API.V2` (struct)
- `AlpacaTradingContracts.API.V2.Account` (struct)
- `AlpacaTradingContracts.API.V2.Account.Activities` (struct)
- `AlpacaTradingContracts.API.V2.Account.Activities.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Account.Activities.Reply` (enum)
- `AlpacaTradingContracts.API.V2.Account.Activities.Reply.ListActivityType` (enum)
- `AlpacaTradingContracts.API.V2.Account.Activities.Reply.ListQuery` (enum)
- `AlpacaTradingContracts.API.V2.Account.Activities.Request` (enum)
- `AlpacaTradingContracts.API.V2.Account.Activities.Request.ListActivityTypeQuery` (struct)
- `AlpacaTradingContracts.API.V2.Account.Activities.Request.ListActivityTypeQuery.Direction` (enum)
- `AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery` (struct)
- `AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery.ActivityTypes` (enum)
- `AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery.Category` (enum)
- `AlpacaTradingContracts.API.V2.Account.Activities.Request.ListQuery.Direction` (enum)
- `AlpacaTradingContracts.API.V2.Account.Configurations` (struct)
- `AlpacaTradingContracts.API.V2.Account.Configurations.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Account.Configurations.Request` (enum)
- `AlpacaTradingContracts.API.V2.Account.Configurations.Request.Update` (struct)
- `AlpacaTradingContracts.API.V2.Account.Configurations.Request.Update.TradeConfirmEmail` (enum)
- `AlpacaTradingContracts.API.V2.Account.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Account.Portfolio` (struct)
- `AlpacaTradingContracts.API.V2.Account.Portfolio.History` (struct)
- `AlpacaTradingContracts.API.V2.Account.Portfolio.History.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Account.Portfolio.History.Reply` (enum)
- `AlpacaTradingContracts.API.V2.Account.Portfolio.History.Reply.GetHeaders` (struct)
- `AlpacaTradingContracts.API.V2.Account.Portfolio.History.Reply.GetHeaders.Values` (struct)
- `AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request` (enum)
- `AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery` (struct)
- `AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.IntradayReporting` (enum)
- `AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.PnlReset` (enum)
- `AlpacaTradingContracts.API.V2.Account.Portfolio.History.Request.GetQuery.Timeframe` (enum)
- `AlpacaTradingContracts.API.V2.Account.Portfolio.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Assets` (struct)
- `AlpacaTradingContracts.API.V2.Assets.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Assets.Request` (enum)
- `AlpacaTradingContracts.API.V2.Assets.Request.ListQuery` (struct)
- `AlpacaTradingContracts.API.V2.Assets.Request.ListQuery.Attributes` (enum)
- `AlpacaTradingContracts.API.V2.Calendar` (struct)
- `AlpacaTradingContracts.API.V2.Calendar.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Calendar.Reply` (enum)
- `AlpacaTradingContracts.API.V2.Calendar.Reply.ListHeaders` (struct)
- `AlpacaTradingContracts.API.V2.Calendar.Reply.ListHeaders.Values` (struct)
- `AlpacaTradingContracts.API.V2.Calendar.Request` (enum)
- `AlpacaTradingContracts.API.V2.Calendar.Request.ListQuery` (struct)
- `AlpacaTradingContracts.API.V2.Calendar.Request.ListQuery.DateType` (enum)
- `AlpacaTradingContracts.API.V2.Clock` (struct)
- `AlpacaTradingContracts.API.V2.Clock.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Clock.Reply` (enum)
- `AlpacaTradingContracts.API.V2.Clock.Reply.GetHeaders` (struct)
- `AlpacaTradingContracts.API.V2.Clock.Reply.GetHeaders.Values` (struct)
- `AlpacaTradingContracts.API.V2.CorporateActions` (struct)
- `AlpacaTradingContracts.API.V2.CorporateActions.Announcements` (struct)
- `AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request` (enum)
- `AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request.ListQuery` (struct)
- `AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request.ListQuery.CaTypes` (enum)
- `AlpacaTradingContracts.API.V2.CorporateActions.Announcements.Request.ListQuery.DateType` (enum)
- `AlpacaTradingContracts.API.V2.CorporateActions.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Options` (struct)
- `AlpacaTradingContracts.API.V2.Options.Contracts` (struct)
- `AlpacaTradingContracts.API.V2.Options.Contracts.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Options.Contracts.Request` (enum)
- `AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery` (struct)
- `AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery.Status` (enum)
- `AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery.Style` (enum)
- `AlpacaTradingContracts.API.V2.Options.Contracts.Request.ListQuery.TypeValue` (enum)
- `AlpacaTradingContracts.API.V2.Options.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Orders` (struct)
- `AlpacaTradingContracts.API.V2.Orders.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Orders.Request` (enum)
- `AlpacaTradingContracts.API.V2.Orders.Request.Create` (struct)
- `AlpacaTradingContracts.API.V2.Orders.Request.Create.EventOutcome` (enum)
- `AlpacaTradingContracts.API.V2.Orders.Request.Create.OrderClass` (enum)
- `AlpacaTradingContracts.API.V2.Orders.Request.Create.PositionIntent` (enum)
- `AlpacaTradingContracts.API.V2.Orders.Request.Create.Side` (enum)
- `AlpacaTradingContracts.API.V2.Orders.Request.Create.StopLoss` (struct)
- `AlpacaTradingContracts.API.V2.Orders.Request.Create.TakeProfit` (struct)
- `AlpacaTradingContracts.API.V2.Orders.Request.Create.TimeInForce` (enum)
- `AlpacaTradingContracts.API.V2.Orders.Request.Create.TypeValue` (enum)
- `AlpacaTradingContracts.API.V2.Orders.Request.GetQuery` (struct)
- `AlpacaTradingContracts.API.V2.Orders.Request.ListQuery` (struct)
- `AlpacaTradingContracts.API.V2.Orders.Request.ListQuery.AssetClass` (enum)
- `AlpacaTradingContracts.API.V2.Orders.Request.ListQuery.Direction` (enum)
- `AlpacaTradingContracts.API.V2.Orders.Request.ListQuery.Status` (enum)
- `AlpacaTradingContracts.API.V2.Orders.Request.Replace` (struct)
- `AlpacaTradingContracts.API.V2.Orders.Request.Replace.TimeInForce` (enum)
- `AlpacaTradingContracts.API.V2.OrdersByClientOrderId` (struct)
- `AlpacaTradingContracts.API.V2.OrdersByClientOrderId.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.OrdersByClientOrderId.Request` (enum)
- `AlpacaTradingContracts.API.V2.OrdersByClientOrderId.Request.GetQuery` (struct)
- `AlpacaTradingContracts.API.V2.Positions` (struct)
- `AlpacaTradingContracts.API.V2.Positions.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Positions.Request` (enum)
- `AlpacaTradingContracts.API.V2.Positions.Request.DeleteQuery` (struct)
- `AlpacaTradingContracts.API.V2.Positions.Request.DeleteSymbolOrAssetIdQuery` (struct)
- `AlpacaTradingContracts.API.V2.Tokenization` (struct)
- `AlpacaTradingContracts.API.V2.Tokenization.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Tokenization.Mint` (struct)
- `AlpacaTradingContracts.API.V2.Tokenization.Mint.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Tokenization.Mint.Request` (enum)
- `AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.Create` (struct)
- `AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.Create.Issuer` (enum)
- `AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.Create.Network` (enum)
- `AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.CreateHeaders` (struct)
- `AlpacaTradingContracts.API.V2.Tokenization.Mint.Request.CreateHeaders.Values` (struct)
- `AlpacaTradingContracts.API.V2.Tokenization.Requests` (struct)
- `AlpacaTradingContracts.API.V2.Tokenization.Requests.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Tokenization.Requests.Request` (enum)
- `AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery` (struct)
- `AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.Issuer` (enum)
- `AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.Network` (enum)
- `AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.Status` (enum)
- `AlpacaTradingContracts.API.V2.Tokenization.Requests.Request.ListQuery.TypeValue` (enum)
- `AlpacaTradingContracts.API.V2.Tokenization.RequestsByClientRequestId` (struct)
- `AlpacaTradingContracts.API.V2.Tokenization.RequestsByClientRequestId.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Tokenization.RequestsByClientRequestId.Request` (enum)
- `AlpacaTradingContracts.API.V2.Tokenization.RequestsByClientRequestId.Request.GetQuery` (struct)
- `AlpacaTradingContracts.API.V2.Wallets` (struct)
- `AlpacaTradingContracts.API.V2.Wallets.Fees` (struct)
- `AlpacaTradingContracts.API.V2.Wallets.Fees.Estimate` (struct)
- `AlpacaTradingContracts.API.V2.Wallets.Fees.Estimate.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Wallets.Fees.Estimate.Request` (enum)
- `AlpacaTradingContracts.API.V2.Wallets.Fees.Estimate.Request.GetQuery` (struct)
- `AlpacaTradingContracts.API.V2.Wallets.Fees.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Wallets.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Wallets.Reply` (enum)
- `AlpacaTradingContracts.API.V2.Wallets.Reply.Get` (enum)
- `AlpacaTradingContracts.API.V2.Wallets.Request` (enum)
- `AlpacaTradingContracts.API.V2.Wallets.Request.GetQuery` (struct)
- `AlpacaTradingContracts.API.V2.Wallets.Request.GetQuery.Chain` (enum)
- `AlpacaTradingContracts.API.V2.Wallets.Request.GetQuery.Network` (enum)
- `AlpacaTradingContracts.API.V2.Wallets.Transfers` (struct)
- `AlpacaTradingContracts.API.V2.Wallets.Transfers.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Wallets.TravelRule` (struct)
- `AlpacaTradingContracts.API.V2.Wallets.TravelRule.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Wallets.TravelRule.Vasps` (struct)
- `AlpacaTradingContracts.API.V2.Wallets.TravelRule.Vasps.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Wallets.TravelRule.Vasps.Request` (enum)
- `AlpacaTradingContracts.API.V2.Wallets.TravelRule.Vasps.Request.ListQuery` (struct)
- `AlpacaTradingContracts.API.V2.Wallets.Whitelists` (struct)
- `AlpacaTradingContracts.API.V2.Wallets.Whitelists.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Wallets.Whitelists.Request` (enum)
- `AlpacaTradingContracts.API.V2.Wallets.Whitelists.Request.Create` (struct)
- `AlpacaTradingContracts.API.V2.Wallets.Whitelists.Request.Create.Chain` (enum)
- `AlpacaTradingContracts.API.V2.Wallets.Whitelists.TravelRuleInfo` (struct)
- `AlpacaTradingContracts.API.V2.Wallets.Whitelists.TravelRuleInfo.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Wallets.Whitelists.TravelRuleInfo.Request` (enum)
- `AlpacaTradingContracts.API.V2.Wallets.Whitelists.TravelRuleInfo.Request.Update` (struct)
- `AlpacaTradingContracts.API.V2.Watchlists` (struct)
- `AlpacaTradingContracts.API.V2.Watchlists.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.Watchlists.Request` (enum)
- `AlpacaTradingContracts.API.V2.Watchlists.Request.Add` (struct)
- `AlpacaTradingContracts.API.V2.Watchlists.Request.Create` (struct)
- `AlpacaTradingContracts.API.V2.Watchlists.Request.Update` (struct)
- `AlpacaTradingContracts.API.V2.WatchlistsByName` (struct)
- `AlpacaTradingContracts.API.V2.WatchlistsByName.Interface` (protocol)
- `AlpacaTradingContracts.API.V2.WatchlistsByName.Request` (enum)
- `AlpacaTradingContracts.API.V2.WatchlistsByName.Request.Add` (struct)
- `AlpacaTradingContracts.API.V2.WatchlistsByName.Request.AddQuery` (struct)
- `AlpacaTradingContracts.API.V2.WatchlistsByName.Request.DeleteQuery` (struct)
- `AlpacaTradingContracts.API.V2.WatchlistsByName.Request.GetQuery` (struct)
- `AlpacaTradingContracts.API.V2.WatchlistsByName.Request.Update` (struct)
- `AlpacaTradingContracts.API.V2.WatchlistsByName.Request.UpdateQuery` (struct)
- `AlpacaTradingContracts.API.V2beta1` (struct)
- `AlpacaTradingContracts.API.V2beta1.Events` (struct)
- `AlpacaTradingContracts.API.V2beta1.Events.Activities` (struct)
- `AlpacaTradingContracts.API.V2beta1.Events.Activities.Interface` (protocol)
- `AlpacaTradingContracts.API.V2beta1.Events.Activities.Request` (enum)
- `AlpacaTradingContracts.API.V2beta1.Events.Activities.Request.SubscribeQuery` (struct)
- `AlpacaTradingContracts.API.V2beta1.Events.Activities.Subscribe.Part` (typealias)
- `AlpacaTradingContracts.API.V2beta1.Events.Interface` (protocol)
- `AlpacaTradingContracts.API.V2beta1.Interface` (protocol)
- `AlpacaTradingContracts.API.V3` (struct)
- `AlpacaTradingContracts.API.V3.Calendar` (struct)
- `AlpacaTradingContracts.API.V3.Calendar.Interface` (protocol)
- `AlpacaTradingContracts.API.V3.Calendar.Reply` (enum)
- `AlpacaTradingContracts.API.V3.Calendar.Reply.GetHeaders` (struct)
- `AlpacaTradingContracts.API.V3.Calendar.Reply.GetHeaders.Values` (struct)
- `AlpacaTradingContracts.API.V3.Calendar.Request` (enum)
- `AlpacaTradingContracts.API.V3.Calendar.Request.GetQuery` (struct)
- `AlpacaTradingContracts.API.V3.Clock` (struct)
- `AlpacaTradingContracts.API.V3.Clock.Interface` (protocol)
- `AlpacaTradingContracts.API.V3.Clock.Reply` (enum)
- `AlpacaTradingContracts.API.V3.Clock.Reply.GetHeaders` (struct)
- `AlpacaTradingContracts.API.V3.Clock.Reply.GetHeaders.Values` (struct)
- `AlpacaTradingContracts.API.V3.Clock.Request` (enum)
- `AlpacaTradingContracts.API.V3.Clock.Request.GetQuery` (struct)
- `AlpacaTradingContracts.API.V3.Interface` (protocol)

### Alpaca_Trading_Test_Support

- `AlpacaTradingContracts.API.Laws` (enum)

### Alpaca_Trading_Types

- `Alpaca.Trading` (enum)
- `Alpaca.Trading.Account` (struct)
- `Alpaca.Trading.Account.CryptoStatus` (enum)
- `Alpaca.Trading.Account.Status` (enum)
- `Alpaca.Trading.AccountConfigurations` (struct)
- `Alpaca.Trading.AccountConfigurations.TradeConfirmEmail` (enum)
- `Alpaca.Trading.ActivityEvent` (struct)
- `Alpaca.Trading.ActivityEvent.Details` (enum)
- `Alpaca.Trading.ActivityEventAsset` (struct)
- `Alpaca.Trading.ActivityNonTradeDetail` (struct)
- `Alpaca.Trading.ActivityNonTradeDetail.Foreign` (enum)
- `Alpaca.Trading.ActivityNonTradeDetail.InterestType` (enum)
- `Alpaca.Trading.ActivityNonTradeDetail.Special` (enum)
- `Alpaca.Trading.ActivityTradeDetail` (struct)
- `Alpaca.Trading.ActivityTradeDetail.ExecutionType` (enum)
- `Alpaca.Trading.ActivityTradeDetail.Side` (enum)
- `Alpaca.Trading.AdvancedInstructions` (struct)
- `Alpaca.Trading.AdvancedInstructions.Algorithm` (enum)
- `Alpaca.Trading.AdvancedInstructions.Destination` (enum)
- `Alpaca.Trading.Alternatives` (struct)
- `Alpaca.Trading.Alternatives.Buffer` (typealias)
- `Alpaca.Trading.Alternatives.Failure` (typealias)
- `Alpaca.Trading.Alternatives.Input` (typealias)
- `Alpaca.Trading.Asset` (struct)
- `Alpaca.Trading.Asset.Attributes` (enum)
- `Alpaca.Trading.Asset.BorrowStatus` (enum)
- `Alpaca.Trading.Asset.Class` (enum)
- `Alpaca.Trading.Asset.Exchange` (enum)
- `Alpaca.Trading.Asset.Status` (enum)
- `Alpaca.Trading.CalendarDay` (struct)
- `Alpaca.Trading.CalendarResponse` (struct)
- `Alpaca.Trading.CanceledOrderResponse` (struct)
- `Alpaca.Trading.Clock` (struct)
- `Alpaca.Trading.Clock.Phase` (enum)
- `Alpaca.Trading.ClockResponse` (struct)
- `Alpaca.Trading.ClosePositionError` (struct)
- `Alpaca.Trading.CorporateAnnouncement` (struct)
- `Alpaca.Trading.CorporateAnnouncement.CaType` (enum)
- `Alpaca.Trading.CryptoTransfer` (struct)
- `Alpaca.Trading.CryptoTransfer.Direction` (enum)
- `Alpaca.Trading.CryptoTransfer.Status` (enum)
- `Alpaca.Trading.CryptoWallet` (struct)
- `Alpaca.Trading.Failure` (enum)
- `Alpaca.Trading.Failure.Explanation` (struct)
- `Alpaca.Trading.Failure.Refusal` (struct)
- `Alpaca.Trading.Failure.Refusal.Body` (typealias)
- `Alpaca.Trading.Failure.Refusal.Buffer` (typealias)
- `Alpaca.Trading.Failure.Refusal.Failure` (typealias)
- `Alpaca.Trading.Failure.Refusal.Input` (typealias)
- `Alpaca.Trading.Failure.Refusal.Output` (typealias)
- `Alpaca.Trading.LegacyCalendarDay` (struct)
- `Alpaca.Trading.LegacyClock` (struct)
- `Alpaca.Trading.ListLocateQuotesResponse` (struct)
- `Alpaca.Trading.ListLocatesResponse` (struct)
- `Alpaca.Trading.Locate` (struct)
- `Alpaca.Trading.Locate.Status` (enum)
- `Alpaca.Trading.LocateQuote` (struct)
- `Alpaca.Trading.LocateQuoteError` (struct)
- `Alpaca.Trading.LocateQuoteError.Code` (enum)
- `Alpaca.Trading.MLegOrderLeg` (struct)
- `Alpaca.Trading.MLegOrderLeg.PositionIntent` (enum)
- `Alpaca.Trading.MLegOrderLeg.Side` (enum)
- `Alpaca.Trading.MarketDetail` (struct)
- `Alpaca.Trading.NonTradeActivity` (struct)
- `Alpaca.Trading.NonTradeActivity.ActivityType` (enum)
- `Alpaca.Trading.NonTradeActivity.Status` (enum)
- `Alpaca.Trading.OptionContract` (struct)
- `Alpaca.Trading.OptionContract.Status` (enum)
- `Alpaca.Trading.OptionContract.Style` (enum)
- `Alpaca.Trading.OptionContract.TypeValue` (enum)
- `Alpaca.Trading.OptionContractsResponse` (struct)
- `Alpaca.Trading.OptionDeliverable` (struct)
- `Alpaca.Trading.OptionDeliverable.SettlementMethod` (enum)
- `Alpaca.Trading.OptionDeliverable.SettlementType` (enum)
- `Alpaca.Trading.OptionDeliverable.TypeValue` (enum)
- `Alpaca.Trading.Order` (struct)
- `Alpaca.Trading.Order.AssetClass` (enum)
- `Alpaca.Trading.Order.EventOutcome` (enum)
- `Alpaca.Trading.Order.GroupRole` (enum)
- `Alpaca.Trading.Order.OrderClass` (enum)
- `Alpaca.Trading.Order.PositionIntent` (enum)
- `Alpaca.Trading.Order.Side` (enum)
- `Alpaca.Trading.Order.Status` (enum)
- `Alpaca.Trading.Order.TimeInForce` (enum)
- `Alpaca.Trading.Order.TypeValue` (enum)
- `Alpaca.Trading.OrderLeg` (struct)
- `Alpaca.Trading.OrderLeg.AssetClass` (enum)
- `Alpaca.Trading.OrderLeg.GroupRole` (enum)
- `Alpaca.Trading.OrderLeg.OrderClass` (enum)
- `Alpaca.Trading.OrderLeg.PositionIntent` (enum)
- `Alpaca.Trading.OrderLeg.Side` (enum)
- `Alpaca.Trading.OrderLeg.Status` (enum)
- `Alpaca.Trading.OrderLeg.TimeInForce` (enum)
- `Alpaca.Trading.OrderLeg.TypeValue` (enum)
- `Alpaca.Trading.PortfolioHistory` (struct)
- `Alpaca.Trading.PortfolioHistory.Timeframe` (enum)
- `Alpaca.Trading.Position` (struct)
- `Alpaca.Trading.Position.AssetClass` (enum)
- `Alpaca.Trading.Position.EventOutcome` (enum)
- `Alpaca.Trading.Position.Exchange` (enum)
- `Alpaca.Trading.Position.Side` (enum)
- `Alpaca.Trading.PositionClosedResponse` (struct)
- `Alpaca.Trading.PositionClosedResponse.Body` (enum)
- `Alpaca.Trading.SearchVASPsResponse` (struct)
- `Alpaca.Trading.TokenizationMintResponse` (struct)
- `Alpaca.Trading.TokenizationMintResponse.Issuer` (enum)
- `Alpaca.Trading.TokenizationMintResponse.Network` (enum)
- `Alpaca.Trading.TokenizationMintResponse.Status` (enum)
- `Alpaca.Trading.TokenizationRequest` (struct)
- `Alpaca.Trading.TokenizationRequest.Issuer` (enum)
- `Alpaca.Trading.TokenizationRequest.Network` (enum)
- `Alpaca.Trading.TokenizationRequest.Status` (enum)
- `Alpaca.Trading.TokenizationRequest.TransferStatus` (enum)
- `Alpaca.Trading.TokenizationRequest.TypeValue` (enum)
- `Alpaca.Trading.TradingActivity` (struct)
- `Alpaca.Trading.TradingActivity.ActivityType` (enum)
- `Alpaca.Trading.TradingActivity.OrderStatus` (enum)
- `Alpaca.Trading.TradingActivity.Side` (enum)
- `Alpaca.Trading.TradingActivity.TypeValue` (enum)
- `Alpaca.Trading.TravelRuleInfo` (struct)
- `Alpaca.Trading.TravelRuleManualEntry` (struct)
- `Alpaca.Trading.USDPositionValues` (struct)
- `Alpaca.Trading.VASP` (struct)
- `Alpaca.Trading.WalletFeeEstimateResponse` (struct)
- `Alpaca.Trading.Watchlist` (struct)
- `Alpaca.Trading.WatchlistWithoutAsset` (struct)
- `Alpaca.Trading.WhitelistedAddress` (struct)
- `Alpaca.Trading.WhitelistedAddress.Status` (enum)

## Operations

### `AlpacaTradingContracts.API.V1.Locates`

- `list(_:)`: `GET /v1/locates`
- `create(_:_:)`: `POST /v1/locates`
- `get(locateId:)`: `GET /v1/locates/{locateId}`

### `AlpacaTradingContracts.API.V1.Locates.Quotes`

- `get(_:)`: `GET /v1/locates/quotes`

### `AlpacaTradingContracts.API.V2.Account`

- `get()`: `GET /v2/account`

### `AlpacaTradingContracts.API.V2.Account.Activities`

- `list(_:)`: `GET /v2/account/activities`
- `list(activityType:_:)`: `GET /v2/account/activities/{activityType}`

### `AlpacaTradingContracts.API.V2.Account.Configurations`

- `get()`: `GET /v2/account/configurations`
- `update(_:)`: `PATCH /v2/account/configurations`

### `AlpacaTradingContracts.API.V2.Account.Portfolio.History`

- `get(_:)`: `GET /v2/account/portfolio/history`

### `AlpacaTradingContracts.API.V2.Assets`

- `list(_:)`: `GET /v2/assets`
- `get(symbolOrAssetId:)`: `GET /v2/assets/{symbolOrAssetId}`

### `AlpacaTradingContracts.API.V2.Calendar`

- `list(_:)`: `GET /v2/calendar`

### `AlpacaTradingContracts.API.V2.Clock`

- `get()`: `GET /v2/clock`

### `AlpacaTradingContracts.API.V2.CorporateActions.Announcements`

- `list(_:)`: `GET /v2/corporate_actions/announcements`
- `get(id:)`: `GET /v2/corporate_actions/announcements/{id}`

### `AlpacaTradingContracts.API.V2.Options.Contracts`

- `list(_:)`: `GET /v2/options/contracts`
- `get(symbolOrId:)`: `GET /v2/options/contracts/{symbolOrId}`

### `AlpacaTradingContracts.API.V2.Orders`

- `list(_:)`: `GET /v2/orders`
- `create(_:)`: `POST /v2/orders`
- `delete()`: `DELETE /v2/orders`
- `get(orderId:_:)`: `GET /v2/orders/{orderId}`
- `replace(orderId:_:)`: `PATCH /v2/orders/{orderId}`
- `delete(orderId:)`: `DELETE /v2/orders/{orderId}`

### `AlpacaTradingContracts.API.V2.OrdersByClientOrderId`

- `get(_:)`: `GET /v2/orders:by_client_order_id`

### `AlpacaTradingContracts.API.V2.Positions`

- `list()`: `GET /v2/positions`
- `delete(_:)`: `DELETE /v2/positions`
- `get(symbolOrAssetId:)`: `GET /v2/positions/{symbolOrAssetId}`
- `delete(symbolOrAssetId:_:)`: `DELETE /v2/positions/{symbolOrAssetId}`
- `exercise(symbolOrAssetId:)`: `POST /v2/positions/{symbolOrAssetId}/exercise`
- `doNotExercise(symbolOrAssetId:)`: `POST /v2/positions/{symbolOrAssetId}/do-not-exercise`

### `AlpacaTradingContracts.API.V2.Tokenization.Mint`

- `create(_:_:)`: `POST /v2/tokenization/mint`

### `AlpacaTradingContracts.API.V2.Tokenization.Requests`

- `list(_:)`: `GET /v2/tokenization/requests`
- `get(tokenizationRequestId:)`: `GET /v2/tokenization/requests/{tokenizationRequestId}`

### `AlpacaTradingContracts.API.V2.Tokenization.RequestsByClientRequestId`

- `get(_:)`: `GET /v2/tokenization/requests:by_client_request_id`

### `AlpacaTradingContracts.API.V2.Wallets`

- `get(_:)`: `GET /v2/wallets`

### `AlpacaTradingContracts.API.V2.Wallets.Fees.Estimate`

- `get(_:)`: `GET /v2/wallets/fees/estimate`

### `AlpacaTradingContracts.API.V2.Wallets.Transfers`

- `list()`: `GET /v2/wallets/transfers`
- `get(transferId:)`: `GET /v2/wallets/transfers/{transferId}`

### `AlpacaTradingContracts.API.V2.Wallets.TravelRule.Vasps`

- `list(_:)`: `GET /v2/wallets/travel-rule/vasps`

### `AlpacaTradingContracts.API.V2.Wallets.Whitelists`

- `list()`: `GET /v2/wallets/whitelists`
- `create(_:)`: `POST /v2/wallets/whitelists`
- `delete(whitelistedAddressId:)`: `DELETE /v2/wallets/whitelists/{whitelistedAddressId}`

### `AlpacaTradingContracts.API.V2.Wallets.Whitelists.TravelRuleInfo`

- `update(whitelistedAddressId:_:)`: `PATCH /v2/wallets/whitelists/{whitelistedAddressId}/travel-rule-info`

### `AlpacaTradingContracts.API.V2.Watchlists`

- `list()`: `GET /v2/watchlists`
- `create(_:)`: `POST /v2/watchlists`
- `get(watchlistId:)`: `GET /v2/watchlists/{watchlistId}`
- `add(watchlistId:_:)`: `POST /v2/watchlists/{watchlistId}`
- `update(watchlistId:_:)`: `PUT /v2/watchlists/{watchlistId}`
- `delete(watchlistId:)`: `DELETE /v2/watchlists/{watchlistId}`
- `delete(watchlistId:symbol:)`: `DELETE /v2/watchlists/{watchlistId}/{symbol}`

### `AlpacaTradingContracts.API.V2.WatchlistsByName`

- `get(_:)`: `GET /v2/watchlists:by_name`
- `add(_:_:)`: `POST /v2/watchlists:by_name`
- `update(_:_:)`: `PUT /v2/watchlists:by_name`
- `delete(_:)`: `DELETE /v2/watchlists:by_name`

### `AlpacaTradingContracts.API.V2beta1.Events.Activities`

- `subscribe(_:)`: `GET /v2beta1/events/activities`

### `AlpacaTradingContracts.API.V3.Calendar`

- `get(market:_:)`: `GET /v3/calendar/{market}`

### `AlpacaTradingContracts.API.V3.Clock`

- `get(_:)`: `GET /v3/clock`

## Laws

- `Alpaca.Trading.API.Laws.reads(_:)`

## Left out

- Alpaca's market data API and its broker API, which are other APIs than the Trading API.
- The WebSocket stream of order updates (`trade_updates`), which the description does not state.
- Signing in with OAuth. `Alpaca.Trading.client(at:key:secret:over:)` sends the key and the secret of an account.
- The end of the event stream: without `until`, `v2beta1.events.activities.subscribe()` runs until the server closes it. The server reports its own errors as comment lines, which a reader of server-sent events skips, so such a stream only ends.
- Which kind of activity an event other than a trade is: the event's `activityType` says it, and its `details` hold the fields of all kinds, each but `systemDate` optional.

## Notice

`Tests/Fixtures/openapi.json` is Alpaca's own description, 58 operations, copied unchanged from [alpacahq/cli](https://github.com/alpacahq/cli/blob/72ba33c33a83f2b45594f446f0783cb9d1cf10b6/api/specs/trading-api.json). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Alpaca, which neither makes nor endorses it.

The generated code differs from the description where the description contradicts itself, as for the lists of wallet transfers: the corrections in `Tests/Fixtures/profile.json` are listed in `Tests/Fixtures/NOTICE.md`.
