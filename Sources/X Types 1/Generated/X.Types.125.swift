public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteMediaSubtitlesResponseData: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InitializeMediaUploadResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var expiresAfterSecs: Int64?
        public var mediaKey: String?

        public init(id: String, expiresAfterSecs: Int64? = nil, mediaKey: String? = nil) {
            self.id = id
            self.expiresAfterSecs = expiresAfterSecs
            self.mediaKey = mediaKey
        }
    }
}
