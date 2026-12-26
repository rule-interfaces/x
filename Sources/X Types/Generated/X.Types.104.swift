public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateChatConversationScreenCaptureBlockingActionSignatures: Hashable, Sendable, JSON.Coded {
        public var encodedMessageEventDetail: String
        public var messageEventSignature: X.UpdateChatConversationScreenCaptureBlockingActionSignaturesMessageEventSignature
        public var messageId: String
        public var signaturePayload: String?

        public init(
            encodedMessageEventDetail: String,
            messageEventSignature: X.UpdateChatConversationScreenCaptureBlockingActionSignaturesMessageEventSignature,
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
