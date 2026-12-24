import Foundation
import StoreKit

public enum StoreProduct: Identifiable, Sendable {
    case subscription(SubscriptionData)
    case consumable(ConsumableData)
    case nonConsumable(NonConsumableData)

    public var id: String {
        switch self {
        case .subscription(let data): return data.id
        case .consumable(let data): return data.id
        case .nonConsumable(let data): return data.id
        }
    }

    public var name: String {
        switch self {
        case .subscription(let data): return data.name
        case .consumable(let data): return data.name
        case .nonConsumable(let data): return data.name
        }
    }

    public var currencyCode: String {
        switch self {
        case .subscription(let data): return data.currencyCode
        case .consumable(let data): return data.currencyCode
        case .nonConsumable(let data): return data.currencyCode
        }
    }

    public var description: String {
        switch self {
        case .subscription(let data): return data.description
        case .consumable(let data): return data.description
        case .nonConsumable(let data): return data.description
        }
    }

    public var entitlement: Components.Schemas.TenantEntitlement {
        switch self {
        case .subscription(let data): return data.entitlement
        case .consumable(let data): return data.entitlement
        case .nonConsumable(let data): return data.entitlement
        }
    }

    public var price: Decimal {
        switch self {
        case .subscription(let data): return data.price
        case .consumable(let data): return data.price
        case .nonConsumable(let data): return data.price
        }
    }

    public var formattedPrice: String {
        switch self {
        case .subscription(let data): return data.formattedPrice
        case .consumable(let data): return data.formattedPrice
        case .nonConsumable(let data): return data.formattedPrice
        }
    }

    public var subscriptionPeriod: Product.SubscriptionPeriod? {
        if case .subscription(let data) = self {
            return data.subscriptionPeriod
        }
        return nil
    }

    /// Days of the introductory offer when it is a free trial, whether or not this
    /// customer can still have it; nil for other products and offers.
    public var freeTrialDays: Int? {
        if case .subscription(let data) = self { return data.freeTrialDays }
        return nil
    }

    /// Whether the current Apple ID can still use an introductory offer.
    public var isEligibleForFreeTrial: Bool {
        if case .subscription(let data) = self { return data.isEligibleForFreeTrial }
        return false
    }

    /// Days a first purchase is free for this customer: `freeTrialDays` only when
    /// the customer is eligible, else nil. Mirrors orca-android's `trialDays`.
    public var eligibleFreeTrialDays: Int? {
        if case .subscription(let data) = self { return data.eligibleFreeTrialDays }
        return nil
    }

    public struct SubscriptionData: Sendable {
        public let id: String
        public let name: String
        public let currencyCode: String
        public let description: String
        public let entitlement: Components.Schemas.TenantEntitlement
        public let price: Decimal
        public let formattedPrice: String
        public let subscriptionPeriod: Product.SubscriptionPeriod?
        /// Days of the intro offer when it is a free trial (a week is 7, a month 30, a year 365); else nil.
        public let freeTrialDays: Int?
        /// Whether the current Apple ID can still use an intro offer.
        public let isEligibleForFreeTrial: Bool

        public init(
            id: String,
            name: String,
            currencyCode: String,
            description: String,
            entitlement: Components.Schemas.TenantEntitlement,
            price: Decimal,
            formattedPrice: String,
            subscriptionPeriod: Product.SubscriptionPeriod?,
            freeTrialDays: Int? = nil,
            isEligibleForFreeTrial: Bool = false
        ) {
            self.id = id
            self.name = name
            self.currencyCode = currencyCode
            self.description = description
            self.entitlement = entitlement
            self.price = price
            self.formattedPrice = formattedPrice
            self.subscriptionPeriod = subscriptionPeriod
            self.freeTrialDays = freeTrialDays
            self.isEligibleForFreeTrial = isEligibleForFreeTrial
        }

        /// `freeTrialDays` when the customer is eligible, else nil.
        public var eligibleFreeTrialDays: Int? {
            FreeTrial.eligibleDays(trialDays: freeTrialDays, isEligible: isEligibleForFreeTrial)
        }
    }

    public struct ConsumableData: Sendable {
        public let id: String
        public let name: String
        public let currencyCode: String
        public let description: String
        public let entitlement: Components.Schemas.TenantEntitlement
        public let price: Decimal
        public let formattedPrice: String
    }

    public struct NonConsumableData: Sendable {
        public let id: String
        public let name: String
        public let currencyCode: String
        public let description: String
        public let entitlement: Components.Schemas.TenantEntitlement
        public let price: Decimal
        public let formattedPrice: String
    }
}
