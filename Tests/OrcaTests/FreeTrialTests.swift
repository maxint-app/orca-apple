import Testing
import Foundation
import StoreKit
import StoreKitTest
@testable import Orca

struct FreeTrialConversionTests {

    @Test func periodUnitsToDays() {
        #expect(FreeTrial.days(unit: .day, value: 3) == 3)
        #expect(FreeTrial.days(unit: .week, value: 1) == 7)
        #expect(FreeTrial.days(unit: .week, value: 2) == 14)
        #expect(FreeTrial.days(unit: .month, value: 1) == 30)
        #expect(FreeTrial.days(unit: .year, value: 1) == 365)
        #expect(FreeTrial.days(unit: .day, value: 0) == nil)
    }

    @Test func noOfferIsNotATrial() {
        #expect(FreeTrial.days(of: nil) == nil)
    }

    @Test func eligibleOnlyWhenEligible() {
        #expect(FreeTrial.eligibleDays(trialDays: 7, isEligible: true) == 7)
        #expect(FreeTrial.eligibleDays(trialDays: 7, isEligible: false) == nil)
        #expect(FreeTrial.eligibleDays(trialDays: nil, isEligible: true) == nil)
        #expect(FreeTrial.eligibleDays(trialDays: nil, isEligible: false) == nil)
    }

    @Test func subscriptionDataExposesEligibleDays() {
        func data(_ days: Int?, _ eligible: Bool) -> StoreProduct {
            .subscription(.init(
                id: "s", name: "S", currencyCode: "USD", description: "",
                entitlement: trialTestEntitlement(), price: 1, formattedPrice: "$1",
                subscriptionPeriod: nil, freeTrialDays: days, isEligibleForFreeTrial: eligible
            ))
        }
        #expect(data(7, true).eligibleFreeTrialDays == 7)
        #expect(data(7, false).eligibleFreeTrialDays == nil)
        #expect(data(7, false).freeTrialDays == 7)
        #expect(data(nil, true).eligibleFreeTrialDays == nil)
    }
}

/// Runs against StoreKit's local test server (`SKTestSession`); a purchase ends eligibility.
/// SKTestSession needs a host app (a bare SwiftPM or xctest process gets `invalidApp` / no
/// products), so this is opt-in: set `ORCA_STOREKIT_TESTS=1` when running inside an app host.
@Suite(.serialized, .enabled(if: ProcessInfo.processInfo.environment["ORCA_STOREKIT_TESTS"] != nil))
struct FreeTrialStoreKitTests {

    @Test func eligibleBeforePurchaseIneligibleAfter() async throws {
        let url = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .appendingPathComponent("Resources/Trial.storekit")
        let session = try SKTestSession(contentsOf: url)
        session.disableDialogs = true
        session.clearTransactions()

        let product = try #require(try await Product.products(for: ["orca.test.monthly"]).first)
        let info = try #require(product.subscription)
        #expect(FreeTrial.days(of: info.introductoryOffer) == 7)
        #expect(await info.isEligibleForIntroOffer)

        _ = try await session.buyProduct(identifier: "orca.test.monthly")

        #expect(FreeTrial.days(of: info.introductoryOffer) == 7)
        #expect(await info.isEligibleForIntroOffer == false)
    }
}

private func trialTestEntitlement() -> Components.Schemas.TenantEntitlement {
    let product = Components.Schemas.TenantEntitlementProduct(
        description: nil, id: "p", metadata: .init(), name: "P", product_id: "x"
    )
    return Components.Schemas.TenantEntitlement(
        description: nil, entitlement_type: .subscription, id: "e", metadata: .init(),
        name: "E", period_ms: nil,
        products: .init(appstore: product, gocardless: product, playstore: product, stripe: product)
    )
}
