public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateUserBroadcastStateResponseDataBroadcast: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var availableForReplay: Bool?
        public var broadcastId: String?
        public var chatOption: Int64?
        public var createdAtMs: String?
        public var endMs: String?
        public var height: Int64?
        public var imageUrl: String?
        public var imageUrlMedium: String?
        public var imageUrlSmall: String?
        public var isHighLatency: Bool?
        public var language: String?
        public var mediaId: String?
        public var mediaKey: String?
        public var scheduledEndMs: String?
        public var scheduledStartMs: String?
        public var startMs: String?
        public var state: String?
        public var status: String?
        public var totalWatched: String?
        public var totalWatching: String?
        public var tweetId: String?
        public var twitterUserId: String?
        public var updatedAtMs: String?
        public var width: Int64?

        public init(
            id: String,
            availableForReplay: Bool? = nil,
            broadcastId: String? = nil,
            chatOption: Int64? = nil,
            createdAtMs: String? = nil,
            endMs: String? = nil,
            height: Int64? = nil,
            imageUrl: String? = nil,
            imageUrlMedium: String? = nil,
            imageUrlSmall: String? = nil,
            isHighLatency: Bool? = nil,
            language: String? = nil,
            mediaId: String? = nil,
            mediaKey: String? = nil,
            scheduledEndMs: String? = nil,
            scheduledStartMs: String? = nil,
            startMs: String? = nil,
            state: String? = nil,
            status: String? = nil,
            totalWatched: String? = nil,
            totalWatching: String? = nil,
            tweetId: String? = nil,
            twitterUserId: String? = nil,
            updatedAtMs: String? = nil,
            width: Int64? = nil
        ) {
            self.id = id
            self.availableForReplay = availableForReplay
            self.broadcastId = broadcastId
            self.chatOption = chatOption
            self.createdAtMs = createdAtMs
            self.endMs = endMs
            self.height = height
            self.imageUrl = imageUrl
            self.imageUrlMedium = imageUrlMedium
            self.imageUrlSmall = imageUrlSmall
            self.isHighLatency = isHighLatency
            self.language = language
            self.mediaId = mediaId
            self.mediaKey = mediaKey
            self.scheduledEndMs = scheduledEndMs
            self.scheduledStartMs = scheduledStartMs
            self.startMs = startMs
            self.state = state
            self.status = status
            self.totalWatched = totalWatched
            self.totalWatching = totalWatching
            self.tweetId = tweetId
            self.twitterUserId = twitterUserId
            self.updatedAtMs = updatedAtMs
            self.width = width
        }
    }
}
