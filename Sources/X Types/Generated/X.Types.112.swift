public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteChatConversationLegacyResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteChatConversationLegacyResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteChatConversationLegacyResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
