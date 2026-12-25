public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteConnectionsByEndpointResponseDataResults: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var uuid: String
        public var errorMessage: String?

        public init(success: Bool, uuid: String, errorMessage: String? = nil) {
            self.success = success
            self.uuid = uuid
            self.errorMessage = errorMessage
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DmEventAttachments: Hashable, Sendable, JSON.Coded {
        public var cardIds: [String]?
        public var mediaKeys: [String]?

        public init(cardIds: [String]? = nil, mediaKeys: [String]? = nil) {
            self.cardIds = cardIds
            self.mediaKeys = mediaKeys
        }
    }
}
