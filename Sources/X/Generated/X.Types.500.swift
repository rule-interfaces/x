public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostAttachments: Hashable, Sendable, JSON.Coded {
        public var mediaKeys: [String]?
        public var mediaSourceTweetId: [String]?
        public var pollIds: [String]?

        public init(mediaKeys: [String]? = nil, mediaSourceTweetId: [String]? = nil, pollIds: [String]? = nil) {
            self.mediaKeys = mediaKeys
            self.mediaSourceTweetId = mediaSourceTweetId
            self.pollIds = pollIds
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostEditControls: Hashable, Sendable, JSON.Coded {
        public var editableUntil: String?
        public var editsRemaining: Int64?
        public var isEditEligible: Bool?

        public init(editableUntil: String? = nil, editsRemaining: Int64? = nil, isEditEligible: Bool? = nil) {
            self.editableUntil = editableUntil
            self.editsRemaining = editsRemaining
            self.isEditEligible = isEditEligible
        }
    }
}
