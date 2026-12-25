public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateActivitySubscriptionResponseData: Hashable, Sendable, JSON.Coded {
        public var subscription: X.CreateActivitySubscriptionResponseDataSubscription?

        public init(subscription: X.CreateActivitySubscriptionResponseDataSubscription? = nil) {
            self.subscription = subscription
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateActivitySubscriptionResponseData: Hashable, Sendable, JSON.Coded {
        public var subscription: X.UpdateActivitySubscriptionResponseDataSubscription?
        public var totalSubscriptions: Int64?

        public init(subscription: X.UpdateActivitySubscriptionResponseDataSubscription? = nil, totalSubscriptions: Int64? = nil) {
            self.subscription = subscription
            self.totalSubscriptions = totalSubscriptions
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteActivitySubscriptionResponseData: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
        }
    }
}
