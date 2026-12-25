public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnmuteBroadcastChatUserResponseData: Hashable, Sendable, JSON.Coded {
        public var muted: Bool

        public init(muted: Bool) {
            self.muted = muted
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BroadcastChatMessage: Hashable, Sendable, JSON.Coded {
        public var authorId: String?
        public var authorName: String?
        public var authorUsername: String?
        public var broadcastId: String?
        public var createdAtMs: String?
        public var id: String?
        public var relaySource: String?
        public var relayUser: String?
        public var replyTo: String?
        public var text: String?

        public init(
            authorId: String? = nil,
            authorName: String? = nil,
            authorUsername: String? = nil,
            broadcastId: String? = nil,
            createdAtMs: String? = nil,
            id: String? = nil,
            relaySource: String? = nil,
            relayUser: String? = nil,
            replyTo: String? = nil,
            text: String? = nil
        ) {
            self.authorId = authorId
            self.authorName = authorName
            self.authorUsername = authorUsername
            self.broadcastId = broadcastId
            self.createdAtMs = createdAtMs
            self.id = id
            self.relaySource = relaySource
            self.relayUser = relayUser
            self.replyTo = replyTo
            self.text = text
        }
    }
}
