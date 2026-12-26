public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostDraftReply: Hashable, Sendable, JSON.Coded {
        public var inReplyToTweetId: String
        public var autoPopulateReplyMetadata: Bool?
        public var excludeReplyUserIds: [String]?

        public init(inReplyToTweetId: String, autoPopulateReplyMetadata: Bool? = nil, excludeReplyUserIds: [String]? = nil) {
            self.inReplyToTweetId = inReplyToTweetId
            self.autoPopulateReplyMetadata = autoPopulateReplyMetadata
            self.excludeReplyUserIds = excludeReplyUserIds
        }
    }
}
