public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinCallResponseData: Hashable, Sendable, JSON.Coded {
        public var sessionId: String
        public var admission: String?
        public var call: X.JoinCallResponseDataCall?
        public var expiresAt: String?
        public var mediaToken: String?
        public var mediaType: String?
        public var mediaUrl: String?

        public init(
            sessionId: String,
            admission: String? = nil,
            call: X.JoinCallResponseDataCall? = nil,
            expiresAt: String? = nil,
            mediaToken: String? = nil,
            mediaType: String? = nil,
            mediaUrl: String? = nil
        ) {
            self.sessionId = sessionId
            self.admission = admission
            self.call = call
            self.expiresAt = expiresAt
            self.mediaToken = mediaToken
            self.mediaType = mediaType
            self.mediaUrl = mediaUrl
        }
    }
}
