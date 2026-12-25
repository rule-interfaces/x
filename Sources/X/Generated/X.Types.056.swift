public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendChatMessageContent: Hashable, Sendable, JSON.Coded {
        public var message: X.SendChatMessageContentMessage?
        public var reactionAdd: X.SendChatMessageContentReactionAdd?
        public var reactionRemove: X.SendChatMessageContentReactionRemove?

        public init(message: X.SendChatMessageContentMessage? = nil, reactionAdd: X.SendChatMessageContentReactionAdd? = nil, reactionRemove: X.SendChatMessageContentReactionRemove? = nil) {
            self.message = message
            self.reactionAdd = reactionAdd
            self.reactionRemove = reactionRemove
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendChatMessageResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.SendChatMessageResponseData?
        public var errors: [X.Problem]?

        public init(data: X.SendChatMessageResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
