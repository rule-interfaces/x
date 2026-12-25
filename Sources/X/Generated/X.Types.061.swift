public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetChatConversationResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ChatConversation?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?

        public init(data: X.ChatConversation? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateChatGroupActionSignatures: Hashable, Sendable, JSON.Coded {
        public var encodedMessageEventDetail: String
        public var messageEventSignature: X.UpdateChatGroupActionSignaturesMessageEventSignature
        public var messageId: String
        public var signaturePayload: String?

        public init(encodedMessageEventDetail: String, messageEventSignature: X.UpdateChatGroupActionSignaturesMessageEventSignature, messageId: String, signaturePayload: String? = nil) {
            self.encodedMessageEventDetail = encodedMessageEventDetail
            self.messageEventSignature = messageEventSignature
            self.messageId = messageId
            self.signaturePayload = signaturePayload
        }
    }
}
