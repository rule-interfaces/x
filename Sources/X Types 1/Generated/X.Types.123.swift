public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaMetadataMetadataUploadSource: Hashable, Sendable, JSON.Coded {
        public var uploadSource: String

        public init(uploadSource: String) {
            self.uploadSource = uploadSource
        }
    }
}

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
