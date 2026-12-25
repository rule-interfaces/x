public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBroadcastResponseData: Hashable, Sendable, JSON.Coded {
        public var broadcastId: String
        public var id: String
        public var shareUrl: String
        public var state: String
        public var chatOption: Int64?
        public var language: String?
        public var liveCategoryId: String?
        public var mediaKey: String?
        public var startMs: String?
        public var title: String?
        public var tweetId: String?

        public init(
            broadcastId: String,
            id: String,
            shareUrl: String,
            state: String,
            chatOption: Int64? = nil,
            language: String? = nil,
            liveCategoryId: String? = nil,
            mediaKey: String? = nil,
            startMs: String? = nil,
            title: String? = nil,
            tweetId: String? = nil
        ) {
            self.broadcastId = broadcastId
            self.id = id
            self.shareUrl = shareUrl
            self.state = state
            self.chatOption = chatOption
            self.language = language
            self.liveCategoryId = liveCategoryId
            self.mediaKey = mediaKey
            self.startMs = startMs
            self.title = title
            self.tweetId = tweetId
        }
    }
}
