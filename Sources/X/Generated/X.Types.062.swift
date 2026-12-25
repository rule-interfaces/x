public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateChatGroupConversationParticipantKeys: Hashable, Sendable, JSON.Coded {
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
    public struct UpdateChatGroupRotatedPmkBundle: Hashable, Sendable, JSON.Coded {
        public var messageSequenceId: String
        public var base64EncodedEncryptedEditMessageKey: String?
        public var base64EncodedEncryptedMessageKey: String?
        public var base64EncodedEncryptedPmk: String?
        public var pmeSequenceId: String?

        public init(
            messageSequenceId: String,
            base64EncodedEncryptedEditMessageKey: String? = nil,
            base64EncodedEncryptedMessageKey: String? = nil,
            base64EncodedEncryptedPmk: String? = nil,
            pmeSequenceId: String? = nil
        ) {
            self.messageSequenceId = messageSequenceId
            self.base64EncodedEncryptedEditMessageKey = base64EncodedEncryptedEditMessageKey
            self.base64EncodedEncryptedMessageKey = base64EncodedEncryptedMessageKey
            self.base64EncodedEncryptedPmk = base64EncodedEncryptedPmk
            self.pmeSequenceId = pmeSequenceId
        }
    }
}
