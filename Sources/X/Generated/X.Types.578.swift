public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleCreateDraftContentStateEntitiesValueDataMediaItems: Hashable, Sendable, JSON.Coded {
        public var mediaCategory: String
        public var mediaId: String

        public init(mediaCategory: String, mediaId: String) {
            self.mediaCategory = mediaCategory
            self.mediaId = mediaId
        }
    }
}
