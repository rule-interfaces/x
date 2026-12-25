public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostEditComplianceObjectSchema: Hashable, Sendable, JSON.Coded {
        public var editTweetIds: [String]
        public var eventAt: String
        public var initialTweetId: String
        public var tweet: X.PostEditComplianceObjectSchema.Tweet

        public init(editTweetIds: [String], eventAt: String, initialTweetId: String, tweet: X.PostEditComplianceObjectSchema.Tweet) {
            self.editTweetIds = editTweetIds
            self.eventAt = eventAt
            self.initialTweetId = initialTweetId
            self.tweet = tweet
        }
    }
}

extension X.PostEditComplianceObjectSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tweet: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
