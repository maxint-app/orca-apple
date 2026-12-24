import Foundation
import StoreKit

/// Free-trial helpers for subscription products. Pure functions, so they test without StoreKit.
enum FreeTrial {

    /// Days in a StoreKit period unit. Same as orca-android (Play's ISO 8601 periods):
    /// a week is 7 days, a month 30 and a year 365, not calendar months.
    static func days(unit: Product.SubscriptionPeriod.Unit, value: Int) -> Int? {
        guard value > 0 else { return nil }
        switch unit {
        case .day: return value
        case .week: return value * 7
        case .month: return value * 30
        case .year: return value * 365
        @unknown default: return nil
        }
    }

    /// Length in days of an intro offer, or nil unless it is a free trial.
    /// A `periodCount` above 1 repeats the period, as on Play's `billingCycleCount`.
    static func days(of offer: Product.SubscriptionOffer?) -> Int? {
        guard let offer, offer.type == .introductory, offer.paymentMode == .freeTrial else { return nil }
        return days(
            unit: offer.period.unit,
            value: offer.period.value * max(offer.periodCount, 1)
        )
    }

    /// The days the customer gets free: `trialDays` only when they are still eligible, else nil.
    static func eligibleDays(trialDays: Int?, isEligible: Bool) -> Int? {
        isEligible ? trialDays : nil
    }
}
