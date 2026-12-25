public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaMetadataResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var associatedMetadata: JSON?

        public init(id: String, associatedMetadata: JSON? = nil) {
            self.id = id
            self.associatedMetadata = associatedMetadata
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaSubtitlesResponseData: Hashable, Sendable, JSON.Coded {
        public var associatedSubtitles: JSON?
        public var id: String?
        public var mediaCategory: String?

        public init(associatedSubtitles: JSON? = nil, id: String? = nil, mediaCategory: String? = nil) {
            self.associatedSubtitles = associatedSubtitles
            self.id = id
            self.mediaCategory = mediaCategory
        }
    }
}
