public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveChatGroupAdminsResponseData: Hashable, Sendable, JSON.Coded {
        public var removed: Bool

        public init(removed: Bool) {
            self.removed = removed
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddChatGroupAdminsActionSignaturesMessageEventSignature: Hashable, Sendable, JSON.Coded {
        public var messageSigningKeyInfoList: [X.AddChatGroupAdminsActionSignaturesMessageEventSignatureMessageSigningKeyInfoList]?
        public var publicKeyVersion: String?
        public var signature: String?
        public var signatureVersion: String?
        public var signingPublicKey: String?
        public var thirdPartyAppSignature: X.AddChatGroupAdminsActionSignaturesMessageEventSignatureThirdPartyAppSignature?

        public init(
            messageSigningKeyInfoList: [X.AddChatGroupAdminsActionSignaturesMessageEventSignatureMessageSigningKeyInfoList]? = nil,
            publicKeyVersion: String? = nil,
            signature: String? = nil,
            signatureVersion: String? = nil,
            signingPublicKey: String? = nil,
            thirdPartyAppSignature: X.AddChatGroupAdminsActionSignaturesMessageEventSignatureThirdPartyAppSignature? = nil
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
