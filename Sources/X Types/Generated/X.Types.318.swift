public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisableChatGroupInviteActionSignaturesMessageEventSignature: Hashable, Sendable, JSON.Coded {
        public var messageSigningKeyInfoList: [X.DisableChatGroupInviteActionSignaturesMessageEventSignatureMessageSigningKeyInfoList]?
        public var publicKeyVersion: String?
        public var signature: String?
        public var signatureVersion: String?
        public var signingPublicKey: String?
        public var thirdPartyAppSignature: X.DisableChatGroupInviteActionSignaturesMessageEventSignatureThirdPartyAppSignature?

        public init(
            messageSigningKeyInfoList: [X.DisableChatGroupInviteActionSignaturesMessageEventSignatureMessageSigningKeyInfoList]? = nil,
            publicKeyVersion: String? = nil,
            signature: String? = nil,
            signatureVersion: String? = nil,
            signingPublicKey: String? = nil,
            thirdPartyAppSignature: X.DisableChatGroupInviteActionSignaturesMessageEventSignatureThirdPartyAppSignature? = nil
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
