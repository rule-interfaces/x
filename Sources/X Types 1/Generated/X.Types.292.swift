public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateChatConversationScreenCaptureDetectionActionSignaturesMessageEventSignatureMessageSigningKeyInfoList: Hashable, Sendable, JSON.Coded {
        public var memberId: String?
        public var publicKeyVersion: String?
        public var signingPublicKey: String?

        public init(memberId: String? = nil, publicKeyVersion: String? = nil, signingPublicKey: String? = nil) {
            self.memberId = memberId
            self.publicKeyVersion = publicKeyVersion
            self.signingPublicKey = signingPublicKey
        }
    }
}
