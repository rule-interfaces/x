public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddChatGroupMembersConversationParticipantKeys: Hashable, Sendable, JSON.Coded {
        public var encryptedConversationKey: String
        public var publicKeyVersion: String
        public var userId: String

        public init(encryptedConversationKey: String, publicKeyVersion: String, userId: String) {
            self.encryptedConversationKey = encryptedConversationKey
            self.publicKeyVersion = publicKeyVersion
            self.userId = userId
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddChatGroupMembersResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.AddChatGroupMembersResponseData?
        public var errors: [X.Problem]?

        public init(data: X.AddChatGroupMembersResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
