public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HidePostsReplyResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.HidePostsReplyResponseData?
        public var errors: [X.Problem]?

        public init(data: X.HidePostsReplyResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPostsByIdsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.Post]?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?
        public var meta: X.GetPostsByIdsResponse.Meta?

        public init(data: [X.Post]? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil, meta: X.GetPostsByIdsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
            self.meta = meta
        }
    }
}

extension X.GetPostsByIdsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var resultCount: Int64?

        public init(resultCount: Int64? = nil) {
            self.resultCount = resultCount
        }
    }
}
