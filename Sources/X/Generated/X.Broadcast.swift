public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Broadcast: Hashable, Sendable, JSON.Coded {
        public var availableForReplay: Bool?
        public var broadcastId: String?
        public var chatOption: Int64?
        public var createdAtMs: String?
        public var endMs: String?
        public var height: Int64?
        public var id: String?
        public var imageUrl: String?
        public var imageUrlMedium: String?
        public var imageUrlSmall: String?
        public var isHighLatency: Bool?
        public var language: String?
        public var liveCategoryId: String?
        public var mediaKey: String?
        public var scheduledEndMs: String?
        public var scheduledStartMs: String?
        public var shareUrl: String?
        public var sourceId: String?
        public var startMs: String?
        public var state: String?
        public var title: String?
        public var totalWatched: String?
        public var totalWatching: String?
        public var tweetId: String?
        public var twitterUserId: String?
        public var updatedAtMs: String?
        public var width: Int64?

        public init(
            availableForReplay: Bool? = nil,
            broadcastId: String? = nil,
            chatOption: Int64? = nil,
            createdAtMs: String? = nil,
            endMs: String? = nil,
            height: Int64? = nil,
            id: String? = nil,
            imageUrl: String? = nil,
            imageUrlMedium: String? = nil,
            imageUrlSmall: String? = nil,
            isHighLatency: Bool? = nil,
            language: String? = nil,
            liveCategoryId: String? = nil,
            mediaKey: String? = nil,
            scheduledEndMs: String? = nil,
            scheduledStartMs: String? = nil,
            shareUrl: String? = nil,
            sourceId: String? = nil,
            startMs: String? = nil,
            state: String? = nil,
            title: String? = nil,
            totalWatched: String? = nil,
            totalWatching: String? = nil,
            tweetId: String? = nil,
            twitterUserId: String? = nil,
            updatedAtMs: String? = nil,
            width: Int64? = nil
        ) {
            self.availableForReplay = availableForReplay
            self.broadcastId = broadcastId
            self.chatOption = chatOption
            self.createdAtMs = createdAtMs
            self.endMs = endMs
            self.height = height
            self.id = id
            self.imageUrl = imageUrl
            self.imageUrlMedium = imageUrlMedium
            self.imageUrlSmall = imageUrlSmall
            self.isHighLatency = isHighLatency
            self.language = language
            self.liveCategoryId = liveCategoryId
            self.mediaKey = mediaKey
            self.scheduledEndMs = scheduledEndMs
            self.scheduledStartMs = scheduledStartMs
            self.shareUrl = shareUrl
            self.sourceId = sourceId
            self.startMs = startMs
            self.state = state
            self.title = title
            self.totalWatched = totalWatched
            self.totalWatching = totalWatching
            self.tweetId = tweetId
            self.twitterUserId = twitterUserId
            self.updatedAtMs = updatedAtMs
            self.width = width
        }
    }
}
