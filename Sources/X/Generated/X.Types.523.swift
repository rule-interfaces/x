public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPostDraftsResponseDataReply: Hashable, Sendable, JSON.Coded {
        public var inReplyToTweetId: String
        public var excludeReplyUserIds: [String]?

        public init(inReplyToTweetId: String, excludeReplyUserIds: [String]? = nil) {
            self.inReplyToTweetId = inReplyToTweetId
            self.excludeReplyUserIds = excludeReplyUserIds
        }
    }
}
