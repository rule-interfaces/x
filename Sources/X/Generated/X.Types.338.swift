public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookConfig: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var id: String?
        public var url: String?
        public var valid: Bool?

        public init(createdAt: String? = nil, id: String? = nil, url: String? = nil, valid: Bool? = nil) {
            self.createdAt = createdAt
            self.id = id
            self.url = url
            self.valid = valid
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateWebhooksResponseData: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: String
        public var url: String
        public var valid: Bool

        public init(createdAt: String, id: String, url: String, valid: Bool) {
            self.createdAt = createdAt
            self.id = id
            self.url = url
            self.valid = valid
        }
    }
}
