public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateChatConversationScreenCaptureDetectionActionSignaturesMessageEventSignatureThirdPartyAppSignature: Hashable, Sendable, JSON.Coded {
        public var publicKeyVersion: String
        public var signature: String
        public var signatureVersion: String
        public var clientApplicationId: String?
        public var ownerUserId: String?

        public init(publicKeyVersion: String, signature: String, signatureVersion: String, clientApplicationId: String? = nil, ownerUserId: String? = nil) {
            self.publicKeyVersion = publicKeyVersion
            self.signature = signature
            self.signatureVersion = signatureVersion
            self.clientApplicationId = clientApplicationId
            self.ownerUserId = ownerUserId
        }
    }
}
