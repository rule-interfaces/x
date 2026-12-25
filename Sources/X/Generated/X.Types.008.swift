public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleCreateDraftCoverMedia: Hashable, Sendable, JSON.Coded {
        public var mediaCategory: String
        public var mediaId: String

        public init(mediaCategory: String, mediaId: String) {
            self.mediaCategory = mediaCategory
            self.mediaId = mediaId
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleCreateDraftResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ArticleCreateDraftResponseData?
        public var errors: [X.Problem]?

        public init(data: X.ArticleCreateDraftResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticlePublishResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ArticlePublishResponseData?
        public var errors: [X.Problem]?

        public init(data: X.ArticlePublishResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
