public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateWebhooksResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ValidateWebhooksResponseData?
        public var errors: [X.Problem]?

        public init(data: X.ValidateWebhooksResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteWebhooksResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteWebhooksResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteWebhooksResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeveloperAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var createdAt: String
        public var name: String

        public init(accountId: String, createdAt: String, name: String) {
            self.accountId = accountId
            self.createdAt = createdAt
            self.name = name
        }
    }
}
