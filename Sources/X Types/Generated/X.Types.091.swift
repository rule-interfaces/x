public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveChatGroupMembersGroupKeyRotationData: Hashable, Sendable, JSON.Coded {
        public var base64EncodedKeyRotation: String?
        public var conversationKeyVersion: String?
        public var conversationParticipantKeys: [X.RemoveChatGroupMembersGroupKeyRotationDataConversationParticipantKeys]?
        public var encryptedAvatar: String?
        public var encryptedDescription: String?
        public var encryptedTitle: String?
        public var rotatedPmkBundle: [X.RemoveChatGroupMembersGroupKeyRotationDataRotatedPmkBundle]?

        public init(
            base64EncodedKeyRotation: String? = nil,
            conversationKeyVersion: String? = nil,
            conversationParticipantKeys: [X.RemoveChatGroupMembersGroupKeyRotationDataConversationParticipantKeys]? = nil,
            encryptedAvatar: String? = nil,
            encryptedDescription: String? = nil,
            encryptedTitle: String? = nil,
            rotatedPmkBundle: [X.RemoveChatGroupMembersGroupKeyRotationDataRotatedPmkBundle]? = nil
        ) {
            self.base64EncodedKeyRotation = base64EncodedKeyRotation
            self.conversationKeyVersion = conversationKeyVersion
            self.conversationParticipantKeys = conversationParticipantKeys
            self.encryptedAvatar = encryptedAvatar
            self.encryptedDescription = encryptedDescription
            self.encryptedTitle = encryptedTitle
            self.rotatedPmkBundle = rotatedPmkBundle
        }
    }
}
