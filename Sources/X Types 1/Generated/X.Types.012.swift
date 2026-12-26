public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDirectMessagesByParticipantIdAttachments: Hashable, Sendable, JSON.Coded {
        public var mediaId: String

        public init(mediaId: String) {
            self.mediaId = mediaId
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDirectMessagesByConversationIdAttachments: Hashable, Sendable, JSON.Coded {
        public var mediaId: String

        public init(mediaId: String) {
            self.mediaId = mediaId
        }
    }
}
