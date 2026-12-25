public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAffiliation: Hashable, Sendable, JSON.Coded {
        public var badgeUrl: String?
        public var description: String?
        public var url: String?
        public var userId: [String]?

        public init(badgeUrl: String? = nil, description: String? = nil, url: String? = nil, userId: [String]? = nil) {
            self.badgeUrl = badgeUrl
            self.description = description
            self.url = url
            self.userId = userId
        }
    }
}
