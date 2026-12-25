public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddConversationKeysActionSignatures: Hashable, Sendable, JSON.Coded {
        public var encodedMessageEventDetail: String
        public var messageEventSignature: X.AddConversationKeysActionSignaturesMessageEventSignature
        public var messageId: String
        public var signaturePayload: String?

        public init(encodedMessageEventDetail: String, messageEventSignature: X.AddConversationKeysActionSignaturesMessageEventSignature, messageId: String, signaturePayload: String? = nil) {
            self.encodedMessageEventDetail = encodedMessageEventDetail
            self.messageEventSignature = messageEventSignature
            self.messageId = messageId
            self.signaturePayload = signaturePayload
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddConversationKeysConnectedAppConversationKeys: Hashable, Sendable, JSON.Coded {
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
