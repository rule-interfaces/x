public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteActivitySubscriptionsByIdsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.DeleteActivitySubscriptionsByIdsResponse.Data]?
        public var errors: [X.DeleteActivitySubscriptionsByIdsResponse.Errors]?
        public var meta: X.DeleteActivitySubscriptionsByIdsResponse.Meta?

        public init(
            data: [X.DeleteActivitySubscriptionsByIdsResponse.Data]? = nil,
            errors: [X.DeleteActivitySubscriptionsByIdsResponse.Errors]? = nil,
            meta: X.DeleteActivitySubscriptionsByIdsResponse.Meta? = nil
        ) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.DeleteActivitySubscriptionsByIdsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool?
        public var subscriptionId: String?

        public init(deleted: Bool? = nil, subscriptionId: String? = nil) {
            self.deleted = deleted
            self.subscriptionId = subscriptionId
        }
    }
}

extension X.DeleteActivitySubscriptionsByIdsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var reason: String?
        public var subscriptionId: String?

        public init(message: String? = nil, reason: String? = nil, subscriptionId: String? = nil) {
            self.message = message
            self.reason = reason
            self.subscriptionId = subscriptionId
        }
    }
}

extension X.DeleteActivitySubscriptionsByIdsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var totalSubscriptions: Int64?

        public init(totalSubscriptions: Int64? = nil) {
            self.totalSubscriptions = totalSubscriptions
        }
    }
}
