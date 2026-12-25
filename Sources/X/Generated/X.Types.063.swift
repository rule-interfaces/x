public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateChatGroupResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UpdateChatGroupResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UpdateChatGroupResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteChatConversationLegacyActionSignatures: Hashable, Sendable, JSON.Coded {
        public var encodedMessageEventDetail: String
        public var messageEventSignature: X.DeleteChatConversationLegacyActionSignaturesMessageEventSignature
        public var messageId: String
        public var signaturePayload: String?

        public init(encodedMessageEventDetail: String, messageEventSignature: X.DeleteChatConversationLegacyActionSignaturesMessageEventSignature, messageId: String, signaturePayload: String? = nil) {
            self.encodedMessageEventDetail = encodedMessageEventDetail
            self.messageEventSignature = messageEventSignature
            self.messageId = messageId
            self.signaturePayload = signaturePayload
        }
    }
}
