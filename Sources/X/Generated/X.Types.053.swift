public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteChatConversationMessageTtlActionSignatures: Hashable, Sendable, JSON.Coded {
        public var encodedMessageEventDetail: String
        public var messageEventSignature: X.DeleteChatConversationMessageTtlActionSignaturesMessageEventSignature
        public var messageId: String
        public var signaturePayload: String?

        public init(
            encodedMessageEventDetail: String,
            messageEventSignature: X.DeleteChatConversationMessageTtlActionSignaturesMessageEventSignature,
            messageId: String,
            signaturePayload: String? = nil
        ) {
            self.encodedMessageEventDetail = encodedMessageEventDetail
            self.messageEventSignature = messageEventSignature
            self.messageId = messageId
            self.signaturePayload = signaturePayload
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteChatConversationMessageTtlResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteChatConversationMessageTtlResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteChatConversationMessageTtlResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
