# Changelog

## 1.0.2

- Fix: purchases now carry the Orca customer UUID as the StoreKit
  `appAccountToken`. Without it the backend could not tie an App Store
  transaction to the customer and `activeEntitlements()` stayed empty.
  `Orca.purchase` now throws `OrcaError.customerNotIdentified` unless
  `Orca.identify` succeeded first.

## 1.0.1

- Fix: `metadata` on `TenantEntitlement`, `TenantEntitlementProduct` and
  `TenantProduct` is now nullable. The API returns `null` for an entitlement
  or product without metadata, and the generated decoder failed the whole
  response (`listEntitlements()` threw a `DecodingError`).

## 1.0.0

- First release: Orca for Apple platforms (StoreKit 2).
