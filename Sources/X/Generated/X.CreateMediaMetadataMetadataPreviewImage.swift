public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaMetadataMetadataPreviewImage: Hashable, Sendable, JSON.Coded {
        public var mediaKey: JSON

        public init(mediaKey: JSON) {
            self.mediaKey = mediaKey
        }
    }
}
