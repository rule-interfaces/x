public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetChatConversationResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ChatConversation?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?

        public init(data: X.ChatConversation? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
        }
    }
}
