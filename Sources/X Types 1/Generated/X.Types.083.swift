public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveChatGroupMembersGroupKeyRotationDataConversationParticipantKeys: Hashable, Sendable, JSON.Coded {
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
