public import JSON
public import JSON_Macros
public import X_Types_1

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
