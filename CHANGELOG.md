# Changelog

## 1.0.1

- Fix: `metadata` on `TenantEntitlement`, `TenantEntitlementProduct` and
  `TenantProduct` is now nullable. The API returns `null` for an entitlement
  or product without metadata, and the generated decoder failed the whole
  response (`listEntitlements()` threw a `DecodingError`).

## 1.0.0

- First release: Orca for Apple platforms (StoreKit 2).
