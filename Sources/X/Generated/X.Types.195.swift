public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateBotTokenResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var token: String
        public var name: String?
        public var scopes: [String]?
        public var tokenExpiresAtMs: Int64?
        public var username: String?

        public init(id: String, token: String, name: String? = nil, scopes: [String]? = nil, tokenExpiresAtMs: Int64? = nil, username: String? = nil) {
            self.id = id
            self.token = token
            self.name = name
            self.scopes = scopes
            self.tokenExpiresAtMs = tokenExpiresAtMs
            self.username = username
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeBotTokenResponseData: Hashable, Sendable, JSON.Coded {
        public var revoked: Bool

        public init(revoked: Bool) {
            self.revoked = revoked
        }
    }
}
