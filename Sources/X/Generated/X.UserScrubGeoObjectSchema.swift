public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserScrubGeoObjectSchema: Hashable, Sendable, JSON.Coded {
        public var eventAt: String
        public var upToTweetId: String
        public var user: X.UserScrubGeoObjectSchema.User

        public init(eventAt: String, upToTweetId: String, user: X.UserScrubGeoObjectSchema.User) {
            self.eventAt = eventAt
            self.upToTweetId = upToTweetId
            self.user = user
        }
    }
}

extension X.UserScrubGeoObjectSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
