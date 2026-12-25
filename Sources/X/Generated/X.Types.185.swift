public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnsureAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var created: Bool

        public init(accountId: String, created: Bool) {
            self.accountId = accountId
            self.created = created
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountActivitySubscriptionCountResponseData: Hashable, Sendable, JSON.Coded {
        public var accountName: String?
        public var provisionedCount: String?
        public var subscriptionsCountAll: String?
        public var subscriptionsCountDirectMessages: String?

        public init(accountName: String? = nil, provisionedCount: String? = nil, subscriptionsCountAll: String? = nil, subscriptionsCountDirectMessages: String? = nil) {
            self.accountName = accountName
            self.provisionedCount = provisionedCount
            self.subscriptionsCountAll = subscriptionsCountAll
            self.subscriptionsCountDirectMessages = subscriptionsCountDirectMessages
        }
    }
}
