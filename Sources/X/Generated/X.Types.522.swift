public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPostDraftsResponseDataMedia: Hashable, Sendable, JSON.Coded {
        public var mediaIds: [String]
        public var taggedUserIds: [String]?

        public init(mediaIds: [String], taggedUserIds: [String]? = nil) {
            self.mediaIds = mediaIds
            self.taggedUserIds = taggedUserIds
        }
    }
}
