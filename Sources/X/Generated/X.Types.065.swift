public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteChatConversationResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteChatConversationResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteChatConversationResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteChatConversationActionSignatures: Hashable, Sendable, JSON.Coded {
        public var encodedMessageEventDetail: String
        public var messageEventSignature: X.MuteChatConversationActionSignaturesMessageEventSignature
        public var messageId: String
        public var signaturePayload: String?

        public init(encodedMessageEventDetail: String, messageEventSignature: X.MuteChatConversationActionSignaturesMessageEventSignature, messageId: String, signaturePayload: String? = nil) {
            self.encodedMessageEventDetail = encodedMessageEventDetail
            self.messageEventSignature = messageEventSignature
            self.messageId = messageId
            self.signaturePayload = signaturePayload
        }
    }
}
