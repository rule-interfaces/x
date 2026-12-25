public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostTakedownComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var eventAt: String
        public var tweet: X.PostTakedownComplianceSchema.Tweet
        public var withheldInCountries: [String]
        public var quoteTweetId: String?

        public init(eventAt: String, tweet: X.PostTakedownComplianceSchema.Tweet, withheldInCountries: [String], quoteTweetId: String? = nil) {
            self.eventAt = eventAt
            self.tweet = tweet
            self.withheldInCountries = withheldInCountries
            self.quoteTweetId = quoteTweetId
        }
    }
}

extension X.PostTakedownComplianceSchema {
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
