public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArchiveChatConversationResponseData: Hashable, Sendable, JSON.Coded {
        public var archived: Bool

        public init(archived: Bool) {
            self.archived = archived
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnarchiveChatConversationLegacyActionSignaturesMessageEventSignature: Hashable, Sendable, JSON.Coded {
        public var messageSigningKeyInfoList: [X.UnarchiveChatConversationLegacyActionSignaturesMessageEventSignatureMessageSigningKeyInfoList]?
        public var publicKeyVersion: String?
        public var signature: String?
        public var signatureVersion: String?
        public var signingPublicKey: String?
        public var thirdPartyAppSignature: X.UnarchiveChatConversationLegacyActionSignaturesMessageEventSignatureThirdPartyAppSignature?

        public init(
            messageSigningKeyInfoList: [X.UnarchiveChatConversationLegacyActionSignaturesMessageEventSignatureMessageSigningKeyInfoList]? = nil,
            publicKeyVersion: String? = nil,
            signature: String? = nil,
            signatureVersion: String? = nil,
            signingPublicKey: String? = nil,
            thirdPartyAppSignature: X.UnarchiveChatConversationLegacyActionSignaturesMessageEventSignatureThirdPartyAppSignature? = nil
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
