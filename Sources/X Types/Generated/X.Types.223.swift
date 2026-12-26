public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPostsQuotedPostsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.Post]?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?
        public var meta: X.GetPostsQuotedPostsResponse.Meta?

        public init(data: [X.Post]? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil, meta: X.GetPostsQuotedPostsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
            self.meta = meta
        }
    }
}

extension X.GetPostsQuotedPostsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var nextToken: String?
        public var resultCount: Int32?

        public init(nextToken: String? = nil, resultCount: Int32? = nil) {
            self.nextToken = nextToken
            self.resultCount = resultCount
        }
    }
}
