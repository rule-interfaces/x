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
