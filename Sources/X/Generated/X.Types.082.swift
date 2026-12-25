public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDirectMessagesConversationMessage: Hashable, Sendable, JSON.Coded {
        public var attachments: [X.CreateDirectMessagesConversationMessageAttachments]?
        public var text: String?

        public init(attachments: [X.CreateDirectMessagesConversationMessageAttachments]? = nil, text: String? = nil) {
            self.attachments = attachments
            self.text = text
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDirectMessagesConversationResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateDirectMessagesConversationResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateDirectMessagesConversationResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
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
