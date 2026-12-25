public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaMetadataMetadataFoundMediaOrigin: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var provider: String

        public init(id: String, provider: String) {
            self.id = id
            self.provider = provider
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaMetadataMetadataManagementInfo: Hashable, Sendable, JSON.Coded {
        public var managed: Bool

        public init(managed: Bool) {
            self.managed = managed
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaMetadataMetadataPreviewImage: Hashable, Sendable, JSON.Coded {
        public var mediaKey: JSON

        public init(mediaKey: JSON) {
            self.mediaKey = mediaKey
        }
    }
}
