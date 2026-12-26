public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatMediaUploadInitializeResponseData: Hashable, Sendable, JSON.Coded {
        public var conversationId: String
        public var mediaHashKey: String
        public var sessionId: String

        public init(conversationId: String, mediaHashKey: String, sessionId: String) {
            self.conversationId = conversationId
            self.mediaHashKey = mediaHashKey
            self.sessionId = sessionId
        }
    }
}
