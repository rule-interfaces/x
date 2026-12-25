public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountActivitySubscriptionsResponseData: Hashable, Sendable, JSON.Coded {
        public var applicationId: String?
        public var subscriptions: [X.GetAccountActivitySubscriptionsResponseDataSubscriptions]?
        public var webhookId: String?
        public var webhookUrl: String?

        public init(applicationId: String? = nil, subscriptions: [X.GetAccountActivitySubscriptionsResponseDataSubscriptions]? = nil, webhookId: String? = nil, webhookUrl: String? = nil) {
            self.applicationId = applicationId
            self.subscriptions = subscriptions
            self.webhookId = webhookId
            self.webhookUrl = webhookUrl
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateAccountActivitySubscriptionResponseData: Hashable, Sendable, JSON.Coded {
        public var subscribed: Bool

        public init(subscribed: Bool) {
            self.subscribed = subscribed
        }
    }
}
