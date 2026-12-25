public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetChatMessageRequestResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ChatMessageRequestDetail?
        public var errors: [X.Problem]?

        public init(data: X.ChatMessageRequestDetail? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcceptChatMessageRequestResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.AcceptChatMessageRequestResponseData?
        public var errors: [X.Problem]?

        public init(data: X.AcceptChatMessageRequestResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetChatSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ChatSettings?
        public var errors: [X.Problem]?

        public init(data: X.ChatSettings? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
