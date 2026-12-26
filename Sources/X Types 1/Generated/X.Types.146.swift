public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetWebhooksStreamLinksResponseData: Hashable, Sendable, JSON.Coded {
        public var applicationId: String?
        public var businessUserId: String?
        public var createdAt: String?
        public var fields: [String]?
        public var instanceId: String?
        public var webhookId: String?

        public init(applicationId: String? = nil, businessUserId: String? = nil, createdAt: String? = nil, fields: [String]? = nil, instanceId: String? = nil, webhookId: String? = nil) {
            self.applicationId = applicationId
            self.businessUserId = businessUserId
            self.createdAt = createdAt
            self.fields = fields
            self.instanceId = instanceId
            self.webhookId = webhookId
        }
    }
}
