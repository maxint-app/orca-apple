# Changelog

## 1.0.3

- Feature: free-trial intro offers. Subscription products expose
  `freeTrialDays` (days of the introductory offer when it is a free trial, else
  nil), `isEligibleForFreeTrial` (`Product.SubscriptionInfo.isEligibleForIntroOffer`
  for the current Apple ID) and `eligibleFreeTrialDays` (the days only when
  eligible, else nil), on `StoreProduct` and `SubscriptionData`. Same as
  orca-android's `trialDays`: a week is 7 days, a month 30, a year 365 (not
  calendar months), times the offer's `periodCount`.
- `queryProducts` is re-fetched after a purchase, since eligibility ends with it.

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
