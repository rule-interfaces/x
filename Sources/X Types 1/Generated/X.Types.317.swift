public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostAttachments: Hashable, Sendable, JSON.Coded {
        public var mediaKeys: [String]?
        public var mediaSourceTweetId: [String]?
        public var pollIds: [String]?

        public init(mediaKeys: [String]? = nil, mediaSourceTweetId: [String]? = nil, pollIds: [String]? = nil) {
            self.mediaKeys = mediaKeys
            self.mediaSourceTweetId = mediaSourceTweetId
            self.pollIds = pollIds
        }
    }
}
