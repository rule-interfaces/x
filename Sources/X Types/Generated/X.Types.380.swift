public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateActivitySubscriptionResponseDataSubscription: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var eventType: String?
        public var expiresAt: String?
        public var filter: X.UpdateActivitySubscriptionResponseDataSubscriptionFilter?
        public var subscriptionId: String?
        public var tag: String?
        public var updatedAt: String?
        public var webhookId: String?

        public init(
            createdAt: String? = nil,
            eventType: String? = nil,
            expiresAt: String? = nil,
            filter: X.UpdateActivitySubscriptionResponseDataSubscriptionFilter? = nil,
            subscriptionId: String? = nil,
            tag: String? = nil,
            updatedAt: String? = nil,
            webhookId: String? = nil
        ) {
            self.createdAt = createdAt
            self.eventType = eventType
            self.expiresAt = expiresAt
            self.filter = filter
            self.subscriptionId = subscriptionId
            self.tag = tag
            self.updatedAt = updatedAt
            self.webhookId = webhookId
        }
    }
}
