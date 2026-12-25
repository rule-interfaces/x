public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var eventAt: String
        public var tweet: X.PostComplianceSchema.Tweet
        public var quoteTweetId: String?

        public init(eventAt: String, tweet: X.PostComplianceSchema.Tweet, quoteTweetId: String? = nil) {
            self.eventAt = eventAt
            self.tweet = tweet
            self.quoteTweetId = quoteTweetId
        }
    }
}

extension X.PostComplianceSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tweet: Hashable, Sendable, JSON.Coded {
        public var authorId: String
        public var id: String

        public init(authorId: String, id: String) {
            self.authorId = authorId
            self.id = id
        }
    }
}
