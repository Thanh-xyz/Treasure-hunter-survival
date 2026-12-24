# T085 — Viking Shop Bridge

Implemented the pure `ThsVikingShopBridge` presentation adapter. It exposes detached overview data, cards for the published Viking Village overview and 11 entities, and icon verification using `ThsSpriteCatalogService` fallback resolution. Unpublished prices, unlock requirements, and summon costs remain explicitly marked rather than inferred.

Validation:

- Targeted `ThsVikingShopBridgeTests`: 30 checks, 0 failures.
- Full gate: executed with logs at `/tmp/opencode/T085-tests`; see command result and retained suite logs.
- `git diff --check`: executed before commit.
