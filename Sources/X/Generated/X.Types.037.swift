public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveChatGroupAdminsActionSignatures: Hashable, Sendable, JSON.Coded {
        public var encodedMessageEventDetail: String
        public var messageEventSignature: X.RemoveChatGroupAdminsActionSignaturesMessageEventSignature
        public var messageId: String
        public var signaturePayload: String?

        public init(encodedMessageEventDetail: String, messageEventSignature: X.RemoveChatGroupAdminsActionSignaturesMessageEventSignature, messageId: String, signaturePayload: String? = nil) {
            self.encodedMessageEventDetail = encodedMessageEventDetail
            self.messageEventSignature = messageEventSignature
            self.messageId = messageId
            self.signaturePayload = signaturePayload
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveChatGroupAdminsResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.RemoveChatGroupAdminsResponseData?
        public var errors: [X.Problem]?

        public init(data: X.RemoveChatGroupAdminsResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
