public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaMetadataMetadataSharedInfo: Hashable, Sendable, JSON.Coded {
        public var shared: Bool

        public init(shared: Bool) {
            self.shared = shared
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaMetadataMetadataStickerInfo: Hashable, Sendable, JSON.Coded {
        public var stickers: [JSON]

        public init(stickers: [JSON]) {
            self.stickers = stickers
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaMetadataMetadataUploadSource: Hashable, Sendable, JSON.Coded {
        public var uploadSource: String

        public init(uploadSource: String) {
            self.uploadSource = uploadSource
        }
    }
}
