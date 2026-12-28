# Notice

`openapi.json` in this folder is Alpaca's description of its Trading API, copied from
https://github.com/alpacahq/cli at commit `72ba33c33a83f2b45594f446f0783cb9d1cf10b6` (committed 3 December 2026),
where it is `api/specs/trading-api.json`. It was copied on 28 December 2026; it was then still the newest version there.
It is licensed under the Apache License 2.0, (c) 2026 Alpaca, the text of which is in `LICENSE`, unchanged from that
commit. The repository has no NOTICE file.

The file was not changed: it is byte-identical to the one at that commit.

`market-data-api.json`, which stands beside it there, was not taken: it states CC BY-SA.

## Corrections

The generator reads the description with the corrections of `profile.json`. Alpaca's server code is not open, so each
follows what the description itself says elsewhere.

| Correction | Source |
|---|---|
| `GET /v2/wallets/transfers` and `GET /v2/wallets/whitelists` answer with a list | the description of the operation and of its reply |
| `GET /v2/wallets` answers with one wallet or with a list | the description of the reply |
| `/v2/account/activities/{activity_type}` has the parameter `activity_type` | the address |
| the two kinds of account activity are told apart by the fields a fill has | the examples of both |
| the events of `/v2beta1/events/activities` are one event each, not a list | the description of the operation |
| the detail of an activity event that is no trade holds the fields of all its kinds, of which only `system_date` is required | the schemas of the kinds, which the required fields do not tell apart |
| `UpdateWatchlistRequest` has a name, symbols or both | its description |
| `exercise` and `do-not-exercise` call their parameter `symbol_or_asset_id`, as the other calls about one position do | the name only; the address is the same |

`x-lists` is no correction: it names three calls that give a page `list`.
