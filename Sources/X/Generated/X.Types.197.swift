public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBotResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var token: String
        public var name: String?
        public var orgOnly: Bool?
        public var scopes: [String]?
        public var tokenExpiresAtMs: Int64?
        public var username: String?

        public init(id: String, token: String, name: String? = nil, orgOnly: Bool? = nil, scopes: [String]? = nil, tokenExpiresAtMs: Int64? = nil, username: String? = nil) {
            self.id = id
            self.token = token
            self.name = name
            self.orgOnly = orgOnly
            self.scopes = scopes
            self.tokenExpiresAtMs = tokenExpiresAtMs
            self.username = username
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBotResponseData: Hashable, Sendable, JSON.Coded {
        public var updated: Bool

        public init(updated: Bool) {
            self.updated = updated
        }
    }
}
