# alpaca-trading

An unofficial interface for the Alpaca API. Not affiliated with or endorsed by Alpaca.

Use this package when a program trades, or manages a trading account, through Alpaca's Trading API.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/alpaca-trading", branch: "main")`
- `.product(name: "Alpaca Trading", package: "alpaca-trading")`
- `.product(name: "Alpaca Trading HTTP Client", package: "alpaca-trading")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Alpaca Trading Test Support", package: "alpaca-trading")`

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

The generated code differs from the description where the description contradicts itself, as for the lists of wallet transfers: the corrections in `Tests/Fixtures/profile.json` are listed in `Tests/Fixtures/NOTICE.md`. `swift run --traits Generator "Alpaca Trading Generator" generate` writes the code again, and `coverage` in the place of `generate` lists what is missing.
