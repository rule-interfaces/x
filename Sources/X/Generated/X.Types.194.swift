public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleCreateDraftContentStateEntities: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: X.ArticleCreateDraftContentStateEntitiesValue

        public init(key: String, value: X.ArticleCreateDraftContentStateEntitiesValue) {
            self.key = key
            self.value = value
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleCreateDraftResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var title: String

        public init(id: String, title: String) {
            self.id = id
            self.title = title
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticlePublishResponseData: Hashable, Sendable, JSON.Coded {
        public var postId: String

        public init(postId: String) {
            self.postId = postId
        }
    }
}
