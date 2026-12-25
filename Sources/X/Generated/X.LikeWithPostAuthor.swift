public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LikeWithPostAuthor: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var id: String?
        public var likedTweetId: String?
        public var timestampMs: Int64?
        public var tweetAuthorId: String?

        public init(createdAt: String? = nil, id: String? = nil, likedTweetId: String? = nil, timestampMs: Int64? = nil, tweetAuthorId: String? = nil) {
            self.createdAt = createdAt
            self.id = id
            self.likedTweetId = likedTweetId
            self.timestampMs = timestampMs
            self.tweetAuthorId = tweetAuthorId
        }
    }
}
