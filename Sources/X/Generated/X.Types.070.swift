public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarkChatConversationUnreadResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.MarkChatConversationUnreadResponseData?
        public var errors: [X.Problem]?

        public init(data: X.MarkChatConversationUnreadResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatMediaUploadInitializeResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ChatMediaUploadInitializeResponseData?
        public var errors: [X.Problem]?

        public init(data: X.ChatMediaUploadInitializeResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatMediaUploadAppendResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ChatMediaUploadAppendResponseData?
        public var errors: [X.Problem]?

        public init(data: X.ChatMediaUploadAppendResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
