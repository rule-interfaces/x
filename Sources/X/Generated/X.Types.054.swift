public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateChatConversationMessageTtlActionSignatures: Hashable, Sendable, JSON.Coded {
        public var encodedMessageEventDetail: String
        public var messageEventSignature: X.UpdateChatConversationMessageTtlActionSignaturesMessageEventSignature
        public var messageId: String
        public var signaturePayload: String?

        public init(
            encodedMessageEventDetail: String,
            messageEventSignature: X.UpdateChatConversationMessageTtlActionSignaturesMessageEventSignature,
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
    public struct UpdateChatConversationMessageTtlResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UpdateChatConversationMessageTtlResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UpdateChatConversationMessageTtlResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
