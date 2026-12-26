public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarkChatConversationReadActionSignaturesMessageEventSignature: Hashable, Sendable, JSON.Coded {
        public var messageSigningKeyInfoList: [X.MarkChatConversationReadActionSignaturesMessageEventSignatureMessageSigningKeyInfoList]?
        public var publicKeyVersion: String?
        public var signature: String?
        public var signatureVersion: String?
        public var signingPublicKey: String?
        public var thirdPartyAppSignature: X.MarkChatConversationReadActionSignaturesMessageEventSignatureThirdPartyAppSignature?

        public init(
            messageSigningKeyInfoList: [X.MarkChatConversationReadActionSignaturesMessageEventSignatureMessageSigningKeyInfoList]? = nil,
            publicKeyVersion: String? = nil,
            signature: String? = nil,
            signatureVersion: String? = nil,
            signingPublicKey: String? = nil,
            thirdPartyAppSignature: X.MarkChatConversationReadActionSignaturesMessageEventSignatureThirdPartyAppSignature? = nil
        ) {
            self.messageSigningKeyInfoList = messageSigningKeyInfoList
            self.publicKeyVersion = publicKeyVersion
            self.signature = signature
            self.signatureVersion = signatureVersion
            self.signingPublicKey = signingPublicKey
            self.thirdPartyAppSignature = thirdPartyAppSignature
        }
    }
}
