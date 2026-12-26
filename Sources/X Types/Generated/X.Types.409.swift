public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleCreateDraftContentStateEntitiesValueData: Hashable, Sendable, JSON.Coded {
        public var caption: String?
        public var entityKey: String?
        public var markdown: String?
        public var mediaItems: [X.ArticleCreateDraftContentStateEntitiesValueDataMediaItems]?
        public var postId: String?
        public var url: String?

        public init(
            caption: String? = nil,
            entityKey: String? = nil,
            markdown: String? = nil,
            mediaItems: [X.ArticleCreateDraftContentStateEntitiesValueDataMediaItems]? = nil,
            postId: String? = nil,
            url: String? = nil
        ) {
            self.caption = caption
            self.entityKey = entityKey
            self.markdown = markdown
            self.mediaItems = mediaItems
            self.postId = postId
            self.url = url
        }
    }
}
